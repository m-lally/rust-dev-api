.PHONY: help install dev build test clean docker-up docker-down migrate

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

install: ## Install dependencies
	cargo build
	cargo install sqlx-cli --no-default-features --features postgres

dev: ## Run in development mode with auto-reload
	cargo watch -x run

build: ## Build release binary
	cargo build --release

test: ## Run tests
	cargo test

docker-up: ## Start Docker services (PostgreSQL & Redis)
	docker-compose up -d
	@echo "Waiting for services to be ready..."
	@sleep 5

docker-down: ## Stop Docker services
	docker-compose down

migrate: ## Run database migrations
	sqlx migrate run

setup: docker-up migrate ## Complete setup (start services + run migrations)
	@echo "✓ Setup complete! Run 'make run' to start the server"

run: ## Run the API server
	cargo run

fmt: ## Format code
	cargo fmt

lint: ## Run clippy
	cargo clippy -- -D warnings

clean: ## Clean build artifacts
	cargo clean
	docker-compose down -v
