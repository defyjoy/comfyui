# Docker Build Optimization Guide

This document covers optimization strategies for building the ComfyUI Docker image.

## Multi-Stage Builds

The current Dockerfile uses a single-stage build. For production, consider a multi-stage build to reduce image size:

```dockerfile
# Build stage
FROM nvidia/cuda:12.1.0-devel-ubuntu22.04 as builder
# ... install build dependencies ...

# Runtime stage
FROM nvidia/cuda:12.1.0-runtime-ubuntu22.04
# ... copy only runtime files ...
```

## Layer Caching

The Dockerfile is structured to maximize layer caching:
1. System dependencies are installed first
2. Python dependencies are installed before cloning ComfyUI
3. ComfyUI is cloned last to allow code changes without rebuilding dependencies

## Build Arguments

You can add build arguments for flexibility:

```dockerfile
ARG PYTHON_VERSION=3.11
ARG CUDA_VERSION=12.1.0
ARG COMFYUI_VERSION=latest
```

## Image Size Reduction

1. **Use .dockerignore** to exclude unnecessary files
2. **Clean apt cache** after installations
3. **Remove build dependencies** in final stage
4. **Use specific versions** instead of `latest` tags

## Build Time Optimization

1. **Parallel installations** where possible
2. **Use pre-built wheels** for Python packages
3. **Cache pip downloads** using BuildKit cache mounts

## Example Optimized Build

```bash
# Use BuildKit for better caching
DOCKER_BUILDKIT=1 docker build -t comfyui:latest .

# Or with docker-compose
COMPOSE_DOCKER_CLI_BUILD=1 DOCKER_BUILDKIT=1 docker-compose build
```

