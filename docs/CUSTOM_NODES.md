# ComfyUI Custom Nodes Guide

## What are Custom Nodes?

Custom nodes are user-created extensions that add new functionality to ComfyUI. They extend the core capabilities by introducing:

- **New processing nodes** - Additional image manipulation, filtering, or transformation operations
- **External tool integrations** - Connect with other AI models, APIs, or services
- **Workflow enhancements** - New ways to organize, save, or manage workflows
- **Specialized features** - Domain-specific tools for particular use cases

Think of custom nodes as plugins that expand what you can do with ComfyUI beyond the built-in functionality.

## How Custom Nodes Work

Custom nodes are Python packages placed in the `custom_nodes/` directory. Each custom node typically consists of:

1. **Node definitions** - Python classes that define inputs, outputs, and processing logic
2. **Registration files** - `__init__.py` files that register nodes with ComfyUI
3. **Dependencies** - Additional Python packages required by the node
4. **UI components** - Optional web UI elements for the ComfyUI interface

When ComfyUI starts, it automatically scans the `custom_nodes/` directory and loads all available custom nodes.

## Installing Custom Nodes in Docker

### Method 1: Using ComfyUI Manager (Recommended)

ComfyUI Manager is a custom node that provides a GUI for installing and managing other custom nodes.

1. **Install ComfyUI Manager:**
   ```bash
   cd custom_nodes
   git clone https://github.com/ltdrdata/ComfyUI-Manager.git
   ```

2. **Restart the container:**
   ```bash
   docker-compose restart comfyui
   ```

3. **Use the Manager:**
   - Open ComfyUI in your browser
   - Look for the "Manager" button in the interface
   - Search for and install custom nodes directly from the UI

### Method 2: Manual Installation via Git

1. **Clone the custom node repository:**
   ```bash
   cd custom_nodes
   git clone <repository-url>
   ```

2. **Install dependencies (if needed):**
   ```bash
   # Access the container shell
   docker-compose exec comfyui bash
   
   # Install dependencies from the custom node's requirements.txt
   cd /app/ComfyUI/custom_nodes/<node-name>
   pip install -r requirements.txt
   ```

3. **Restart the container:**
   ```bash
   docker-compose restart comfyui
   ```

### Method 3: Manual Installation from ZIP

1. **Download the custom node:**
   - Download the ZIP file from the repository's releases or main branch

2. **Extract to custom_nodes:**
   ```bash
   cd custom_nodes
   unzip <node-name>.zip
   ```

3. **Install dependencies and restart:**
   ```bash
   docker-compose exec comfyui bash
   cd /app/ComfyUI/custom_nodes/<node-name>
   pip install -r requirements.txt
   exit
   docker-compose restart comfyui
   ```

## Popular Custom Nodes

Here are some popular custom nodes you might want to install:

### ComfyUI Manager
- **Repository:** https://github.com/ltdrdata/ComfyUI-Manager
- **Purpose:** Manage and install other custom nodes
- **Installation:** First custom node you should install

### ControlNet Preprocessors
- **Repository:** https://github.com/Fannovel16/comfyui_controlnet_aux
- **Purpose:** Additional ControlNet preprocessing nodes
- **Dependencies:** Various image processing libraries

### Image Utilities
- **Repository:** https://github.com/rgthree/rgthree-comfy
- **Purpose:** Additional image manipulation utilities
- **Features:** Image blending, filtering, transformations

### AnimateDiff
- **Repository:** https://github.com/Kosinkadink/ComfyUI-AnimateDiff-Evolved
- **Purpose:** Generate animated images/videos
- **Use case:** Animation workflows

### IPAdapter
- **Repository:** https://github.com/cubiq/ComfyUI_IPAdapter_plus
- **Purpose:** Image prompt adapter for style transfer
- **Features:** Advanced image-to-image generation

## Directory Structure

After installing custom nodes, your directory structure will look like:

```
custom_nodes/
├── ComfyUI-Manager/
│   ├── __init__.py
│   ├── nodes.py
│   └── ...
├── comfyui_controlnet_aux/
│   ├── __init__.py
│   ├── nodes.py
│   └── ...
└── <other-custom-nodes>/
    └── ...
```

## Verifying Installation

1. **Check container logs:**
   ```bash
   docker-compose logs comfyui | grep -i "custom"
   ```

2. **Check in ComfyUI:**
   - Open ComfyUI in your browser
   - Right-click in the node menu
   - Look for your custom node names in the list

3. **Check filesystem:**
   ```bash
   docker-compose exec comfyui ls -la /app/ComfyUI/custom_nodes
   ```

## Troubleshooting Custom Nodes

### Node Not Appearing

1. **Check installation location:**
   ```bash
   docker-compose exec comfyui ls -la /app/ComfyUI/custom_nodes
   ```
   Ensure the node is directly in `custom_nodes/`, not nested deeper.

2. **Check for errors in logs:**
   ```bash
   docker-compose logs comfyui | grep -i error
   ```

3. **Verify `__init__.py` exists:**
   Each custom node directory should have an `__init__.py` file.

### Missing Dependencies

1. **Install dependencies manually:**
   ```bash
   docker-compose exec comfyui bash
   cd /app/ComfyUI/custom_nodes/<node-name>
   pip install -r requirements.txt
   ```

2. **Check node documentation:**
   Many custom nodes have specific dependency requirements listed in their README.

### Import Errors

1. **Check Python compatibility:**
   Some custom nodes may require specific Python versions.

2. **Verify all dependencies:**
   ```bash
   docker-compose exec comfyui pip list | grep <package-name>
   ```

3. **Check for conflicting nodes:**
   Some custom nodes may conflict with each other.

### Node Crashes ComfyUI

1. **Remove the problematic node:**
   ```bash
   rm -rf custom_nodes/<problematic-node>
   docker-compose restart comfyui
   ```

2. **Check logs for specific errors:**
   ```bash
   docker-compose logs comfyui
   ```

3. **Report issues:**
   Check the custom node's GitHub repository for known issues.

## Updating Custom Nodes

### Using ComfyUI Manager

1. Open ComfyUI Manager in the web interface
2. Check for updates
3. Update nodes directly from the UI

### Manual Update

1. **Update via Git:**
   ```bash
   cd custom_nodes/<node-name>
   git pull
   docker-compose restart comfyui
   ```

2. **Reinstall if needed:**
   ```bash
   rm -rf custom_nodes/<node-name>
   git clone <repository-url> custom_nodes/<node-name>
   docker-compose restart comfyui
   ```

## Creating Your Own Custom Node

### Basic Structure

1. **Create directory:**
   ```bash
   mkdir -p custom_nodes/my_custom_node
   ```

2. **Create node file (`my_custom_node.py`):**
   ```python
   class MyCustomNode:
       @classmethod
       def INPUT_TYPES(cls):
           return {
               "required": {
                   "input_image": ("IMAGE",),
                   "strength": ("FLOAT", {"default": 1.0, "min": 0.0, "max": 10.0})
               }
           }
       
       RETURN_TYPES = ("IMAGE",)
       FUNCTION = "process"
       CATEGORY = "image/processing"
       
       def process(self, input_image, strength):
           # Your processing logic here
           output_image = input_image * strength
           return (output_image,)
   ```

3. **Create `__init__.py`:**
   ```python
   from .my_custom_node import MyCustomNode
   
   NODE_CLASS_MAPPINGS = {
       "MyCustomNode": MyCustomNode
   }
   
   NODE_DISPLAY_NAME_MAPPINGS = {
       "MyCustomNode": "My Custom Node"
   }
   ```

4. **Restart ComfyUI:**
   ```bash
   docker-compose restart comfyui
   ```

## Best Practices

1. **Use ComfyUI Manager** for easy installation and updates
2. **Keep custom_nodes backed up** - they're in a mounted volume
3. **Read node documentation** before installing
4. **Check compatibility** with your ComfyUI version
5. **Install one at a time** to identify conflicts
6. **Keep dependencies updated** to avoid conflicts

## Additional Resources

- [ComfyUI Custom Nodes Documentation](https://docs.comfy.org/development/core-concepts/custom-nodes)
- [ComfyUI Manager Repository](https://github.com/ltdrdata/ComfyUI-Manager)
- [ComfyUI Community Custom Nodes](https://github.com/topics/comfyui-custom-node)
- [ComfyUI Discord](https://discord.gg/comfyui) - Community support

