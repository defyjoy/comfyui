# ComfyUI Docker Setup Guide

This guide explains how to build and run ComfyUI using Docker.

## Prerequisites

- Docker Engine 20.10 or later
- Docker Compose 2.0 or later
- NVIDIA Docker runtime (for GPU support)
- NVIDIA GPU with CUDA support (recommended)

### Installing NVIDIA Docker Runtime

For GPU support, you need to install the NVIDIA Container Toolkit:

```bash
# Ubuntu/Debian
distribution=$(. /etc/os-release;echo $ID$VERSION_ID)
curl -s -L https://nvidia.github.io/nvidia-docker/gpgkey | sudo apt-key add -
curl -s -L https://nvidia.github.io/nvidia-docker/$distribution/nvidia-docker.list | sudo tee /etc/apt/sources.list.d/nvidia-docker.list

sudo apt-get update && sudo apt-get install -y nvidia-container-toolkit
sudo systemctl restart docker
```

## Quick Start

### Using Docker Compose (Recommended)

1. **Build and start the container:**
   ```bash
   docker-compose up -d
   ```

2. **View logs:**
   ```bash
   docker-compose logs -f
   ```

3. **Access ComfyUI:**
   Open your browser and navigate to `http://localhost:8188`

4. **Stop the container:**
   ```bash
   docker-compose down
   ```

### Using Docker directly

1. **Build the image:**
   ```bash
   docker build -t comfyui:latest .
   ```

2. **Run the container:**
   ```bash
   docker run -d \
     --name comfyui \
     --gpus all \
     -p 8188:8188 \
     -v $(pwd)/models:/app/ComfyUI/models \
     -v $(pwd)/output:/app/ComfyUI/output \
     -v $(pwd)/input:/app/ComfyUI/input \
     -v $(pwd)/custom_nodes:/app/ComfyUI/custom_nodes \
     comfyui:latest
   ```

3. **Access ComfyUI:**
   Open your browser and navigate to `http://localhost:8188`

## Directory Structure

The setup uses the following directory structure:

```
comfyui/
├── Dockerfile
├── docker-compose.yml
├── requirements.txt
├── .dockerignore
├── models/          # Mounted volume for model files
│   ├── checkpoints/
│   ├── vae/
│   ├── loras/
│   ├── upscale_models/
│   └── controlnet/
├── output/          # Mounted volume for generated images
├── input/           # Mounted volume for input images
└── custom_nodes/    # Mounted volume for custom nodes
```

## Adding Models

1. **Checkpoint models:** Place `.safetensors` or `.ckpt` files in `models/checkpoints/`
2. **VAE models:** Place VAE files in `models/vae/`
3. **LoRA models:** Place LoRA files in `models/loras/`
4. **Upscale models:** Place upscale models in `models/upscale_models/`
5. **ControlNet models:** Place ControlNet models in `models/controlnet/`

## Custom Nodes

Custom nodes are extensions that add new functionality to ComfyUI. They are Python packages placed in the `custom_nodes/` directory.

### Quick Installation

1. **Install ComfyUI Manager (recommended first step):**
   ```bash
   cd custom_nodes
   git clone https://github.com/ltdrdata/ComfyUI-Manager.git
   docker-compose restart comfyui
   ```

2. **Or install any custom node manually:**
   ```bash
   cd custom_nodes
   git clone <repository-url>
   docker-compose restart comfyui
   ```

3. **Install dependencies if needed:**
   ```bash
   docker-compose exec comfyui bash
   cd /app/ComfyUI/custom_nodes/<node-name>
   pip install -r requirements.txt
   exit
   docker-compose restart comfyui
   ```

For detailed information about custom nodes, installation methods, troubleshooting, and creating your own, see the [Custom Nodes Guide](CUSTOM_NODES.md).

## Configuration

### Environment Variables

You can customize the container behavior using environment variables in `docker-compose.yml`:

- `NVIDIA_VISIBLE_DEVICES`: Controls which GPUs are visible (default: `all`)
- `NVIDIA_DRIVER_CAPABILITIES`: GPU capabilities (default: `compute,utility`)

### Port Configuration

To change the port, modify the port mapping in `docker-compose.yml`:

```yaml
ports:
  - "YOUR_PORT:8188"
```

## Troubleshooting

### GPU Not Detected

1. Verify NVIDIA Docker runtime is installed:
   ```bash
   docker run --rm --gpus all nvidia/cuda:12.1.0-base-ubuntu22.04 nvidia-smi
   ```

2. Check Docker Compose GPU configuration in `docker-compose.yml`

### Container Won't Start

1. Check logs:
   ```bash
   docker-compose logs comfyui
   ```

2. Verify port 8188 is not in use:
   ```bash
   lsof -i :8188
   ```

### Out of Memory Errors

- Reduce batch size in ComfyUI workflows
- Use smaller models
- Ensure sufficient GPU memory

## Updating ComfyUI

To update ComfyUI to the latest version:

```bash
# Rebuild the image
docker-compose build --no-cache

# Restart the container
docker-compose up -d
```

## Building for CPU Only

If you don't have a GPU, modify the Dockerfile to use CPU-only PyTorch:

1. Change the base image in Dockerfile:
   ```dockerfile
   FROM ubuntu:22.04
   ```

2. Install CPU-only PyTorch:
   ```dockerfile
   RUN pip3 install --no-cache-dir torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu
   ```

3. Remove GPU-related configurations from `docker-compose.yml`

## Additional Resources

- [ComfyUI GitHub Repository](https://github.com/comfyanonymous/ComfyUI)
- [ComfyUI Documentation](https://github.com/comfyanonymous/ComfyUI/wiki)
- [Docker Documentation](https://docs.docker.com/)

