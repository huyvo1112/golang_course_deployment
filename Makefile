.PHONY: help up down restart status ps logs logs-nginx logs-app pull deploy update config

COMPOSE ?= docker-compose
COMPOSE_FILE ?= docker-compose.yaml

# Run from the deployment repository directory.
DC = $(COMPOSE) -f $(COMPOSE_FILE)

help: ## Show available commands
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "%-14s %s\n", $$1, $$2}'

config: ## Validate the Docker Compose configuration
	$(DC) config

pull: ## Pull the latest images defined in Docker Compose
	$(DC) pull

up: ## Start all services in detached mode
	$(DC) up -d

deploy: pull up ## Pull images and deploy/recreate services

update: ## Pull images and recreate services without removing named volumes
	$(DC) pull
	$(DC) up -d --remove-orphans

down: ## Stop and remove containers and the default network (keeps named volumes)
	$(DC) down