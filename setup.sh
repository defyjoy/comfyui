#!/bin/bash

# ComfyUI Docker Setup Script
# This script initializes the directory structure for ComfyUI Docker setup

set -e

echo "Setting up ComfyUI Docker environment..."

# Create directory structure
echo "Creating directory structure..."
mkdir -p models/checkpoints
mkdir -p models/vae
mkdir -p models/loras
mkdir -p models/upscale_models
mkdir -p models/controlnet
mkdir -p output
mkdir -p input
mkdir -p custom_nodes

# Set proper permissions
echo "Setting permissions..."
chmod -R 755 models
chmod -R 755 output
chmod -R 755 input
chmod -R 755 custom_nodes

echo "✅ Directory structure created successfully!"
echo ""
echo "Next steps:"
echo "1. Add your model files to the models/ directory"
echo "2. Run 'docker-compose up -d' to start ComfyUI"
echo "3. Access ComfyUI at http://localhost:8188"
echo ""
echo "For more information, see docs/DOCKER_SETUP.md"

