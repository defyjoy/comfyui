#!/bin/bash

# ComfyUI Custom Node Installation Script
# Usage: ./install_custom_node.sh <repository-url> [node-name]

set -e

if [ $# -lt 1 ]; then
    echo "Usage: $0 <repository-url> [node-name]"
    echo ""
    echo "Examples:"
    echo "  $0 https://github.com/ltdrdata/ComfyUI-Manager.git"
    echo "  $0 https://github.com/ltdrdata/ComfyUI-Manager.git ComfyUI-Manager"
    exit 1
fi

REPO_URL=$1
NODE_NAME=${2:-$(basename "$REPO_URL" .git)}

echo "Installing custom node: $NODE_NAME"
echo "Repository: $REPO_URL"
echo ""

# Ensure custom_nodes directory exists
mkdir -p custom_nodes

# Change to custom_nodes directory
cd custom_nodes

# Check if node already exists
if [ -d "$NODE_NAME" ]; then
    echo "⚠️  Node '$NODE_NAME' already exists!"
    read -p "Do you want to update it? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Updating existing node..."
        cd "$NODE_NAME"
        git pull || echo "⚠️  Could not update via git. You may need to reinstall manually."
        cd ..
    else
        echo "Installation cancelled."
        exit 1
    fi
else
    echo "Cloning repository..."
    git clone "$REPO_URL" "$NODE_NAME"
fi

# Check if requirements.txt exists
if [ -f "$NODE_NAME/requirements.txt" ]; then
    echo ""
    echo "📦 Found requirements.txt. Installing dependencies..."
    echo "   (This will be done inside the container)"
    echo ""
    read -p "Install dependencies now? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Installing dependencies in container..."
        docker-compose exec -T comfyui bash -c "cd /app/ComfyUI/custom_nodes/$NODE_NAME && pip install -r requirements.txt" || {
            echo "⚠️  Failed to install dependencies automatically."
            echo "   You can install them manually:"
            echo "   docker-compose exec comfyui bash"
            echo "   cd /app/ComfyUI/custom_nodes/$NODE_NAME"
            echo "   pip install -r requirements.txt"
        }
    fi
fi

echo ""
echo "✅ Custom node '$NODE_NAME' installed successfully!"
echo ""
echo "Next steps:"
echo "1. Restart the container: docker-compose restart comfyui"
echo "2. Open ComfyUI and check for the new node in the node menu"
echo "3. Check logs if the node doesn't appear: docker-compose logs comfyui"

