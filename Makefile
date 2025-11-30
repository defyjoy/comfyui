.PHONY: help build up down logs restart clean shell

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Available targets:'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-15s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

build: ## Build the Docker image
	docker-compose build

up: ## Start ComfyUI container
	docker-compose up -d

down: ## Stop ComfyUI container
	docker-compose down

logs: ## View container logs
	docker-compose logs -f comfyui

restart: ## Restart ComfyUI container
	docker-compose restart comfyui

clean: ## Remove container and volumes (WARNING: deletes data)
	docker-compose down -v

shell: ## Open a shell in the running container
	docker-compose exec comfyui /bin/bash

rebuild: ## Rebuild image without cache and restart
	docker-compose build --no-cache
	docker-compose up -d

status: ## Show container status
	docker-compose ps

