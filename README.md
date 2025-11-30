# ComfyUI Docker Setup

A complete Docker setup for running ComfyUI, a powerful and modular stable diffusion GUI and backend.

## Quick Start

```bash
# Build and start
docker-compose up -d

# View logs
docker-compose logs -f

# Access ComfyUI
# Open http://localhost:8188 in your browser
```

## Features

- ✅ GPU support with NVIDIA CUDA
- ✅ Persistent storage for models and outputs
- ✅ Custom nodes support
- ✅ Health checks
- ✅ Production-ready configuration

## Requirements

- Docker Engine 20.10+
- Docker Compose 2.0+
- NVIDIA Docker runtime (for GPU)
- NVIDIA GPU with CUDA support

## Documentation

- [Docker Setup Guide](docs/DOCKER_SETUP.md) - Complete setup and usage instructions
- [Custom Nodes Guide](docs/CUSTOM_NODES.md) - Everything about custom nodes: what they are, how to install, and how to create your own
- [Build Optimization](docs/BUILD_OPTIMIZATION.md) - Tips for optimizing Docker builds

## Directory Structure

```
comfyui/
├── Dockerfile              # Main Docker build file
├── docker-compose.yml      # Docker Compose configuration
├── requirements.txt        # Python dependencies
├── .dockerignore          # Files to exclude from build
├── models/                # Model files (mounted volume)
├── output/                # Generated images (mounted volume)
├── input/                 # Input images (mounted volume)
└── custom_nodes/          # Custom nodes (mounted volume)
```

## Usage

### Start ComfyUI

```bash
docker-compose up -d
```

### Stop ComfyUI

```bash
docker-compose down
```

### View Logs

```bash
docker-compose logs -f comfyui
```

### Rebuild Image

```bash
docker-compose build --no-cache
docker-compose up -d
```

## Adding Models

Place your models in the respective directories:

- **Checkpoints**: `models/checkpoints/`
- **VAE**: `models/vae/`
- **LoRA**: `models/loras/`
- **Upscale Models**: `models/upscale_models/`
- **ControlNet**: `models/controlnet/`

## Custom Nodes

Custom nodes are extensions that add new functionality to ComfyUI. Install them using:

**Quick install with script:**
```bash
./install_custom_node.sh https://github.com/ltdrdata/ComfyUI-Manager.git
docker-compose restart comfyui
```

**Manual install:**
```bash
cd custom_nodes
git clone <repository-url>
docker-compose restart comfyui
```

For detailed information, see [Custom Nodes Guide](docs/CUSTOM_NODES.md).

## Troubleshooting

See the [Docker Setup Guide](docs/DOCKER_SETUP.md) for detailed troubleshooting steps.

## License

This Docker setup is provided as-is. ComfyUI itself is licensed under its respective license.

