.PHONY: help install install-backend install-frontend dev dev-backend dev-frontend test test-backend test-frontend lint lint-backend lint-frontend format format-backend format-frontend clean docker-build docker-up docker-down docker-logs

# Default target
help:
	@echo "Available commands:"
	@echo "  make install          - Install all dependencies"
	@echo "  make dev              - Run development servers (backend + frontend)"
	@echo "  make test             - Run all tests"
	@echo "  make lint             - Run all linters"
	@echo "  make format           - Format all code"
	@echo "  make docker-build     - Build Docker images"
	@echo "  make docker-up        - Start Docker containers"
	@echo "  make docker-down      - Stop Docker containers"
	@echo "  make clean            - Clean build artifacts"

# Installation
install: install-backend install-frontend

install-backend:
	@echo "Installing backend dependencies..."
	cd backend && pip install -r requirements-dev.txt
	cd backend && pre-commit install

install-frontend:
	@echo "Installing frontend dependencies..."
	cd frontend && npm install

# Development
dev:
	@echo "Starting development servers..."
	@make -j 2 dev-backend dev-frontend

dev-backend:
	@echo "Starting backend development server..."
	cd backend && uvicorn src.main:app --reload --host 0.0.0.0 --port 8000

dev-frontend:
	@echo "Starting frontend development server..."
	cd frontend && npm run dev

# Testing
test: test-backend test-frontend

test-backend:
	@echo "Running backend tests..."
	cd backend && pytest tests/ --cov=src --cov-report=term-missing

test-frontend:
	@echo "Running frontend tests..."
	cd frontend && npm run test

test-coverage:
	@echo "Running tests with coverage..."
	cd backend && pytest tests/ --cov=src --cov-report=html
	cd frontend && npm run test:coverage

# Linting
lint: lint-backend lint-frontend

lint-backend:
	@echo "Linting backend code..."
	cd backend && ruff check src/
	cd backend && mypy src/

lint-frontend:
	@echo "Linting frontend code..."
	cd frontend && npm run lint
	cd frontend && npm run type-check

# Formatting
format: format-backend format-frontend

format-backend:
	@echo "Formatting backend code..."
	cd backend && black src/ tests/
	cd backend && ruff check --fix src/

format-frontend:
	@echo "Formatting frontend code..."
	cd frontend && npm run format

# Docker
docker-build:
	@echo "Building Docker images..."
	docker-compose build

docker-up:
	@echo "Starting Docker containers..."
	docker-compose up -d

docker-down:
	@echo "Stopping Docker containers..."
	docker-compose down

docker-logs:
	@echo "Showing Docker logs..."
	docker-compose logs -f

docker-restart:
	@echo "Restarting Docker containers..."
	docker-compose restart

docker-clean:
	@echo "Cleaning Docker resources..."
	docker-compose down -v
	docker system prune -f

# Database
db-migrate:
	@echo "Running database migrations..."
	cd backend && alembic upgrade head

db-rollback:
	@echo "Rolling back database migration..."
	cd backend && alembic downgrade -1

db-reset:
	@echo "Resetting database..."
	cd backend && alembic downgrade base
	cd backend && alembic upgrade head

# Cleaning
clean:
	@echo "Cleaning build artifacts..."
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
	find . -type f -name "*.pyo" -delete
	find . -type d -name "*.egg-info" -exec rm -rf {} +
	find . -type d -name ".pytest_cache" -exec rm -rf {} +
	find . -type d -name ".mypy_cache" -exec rm -rf {} +
	find . -type d -name ".ruff_cache" -exec rm -rf {} +
	cd frontend && rm -rf .next node_modules/.cache

# Pre-commit
pre-commit:
	@echo "Running pre-commit hooks..."
	pre-commit run --all-files

# Setup
setup: install
	@echo "Setting up project..."
	cp .env.example .env
	@echo "Project setup complete! Edit .env with your configuration."

# Production build
build-backend:
	@echo "Building backend for production..."
	docker build -f Dockerfile.backend -t mood-movies-backend:latest .

build-frontend:
	@echo "Building frontend for production..."
	docker build -f Dockerfile.frontend -t mood-movies-frontend:latest .

build: build-backend build-frontend

# Health check
health:
	@echo "Checking service health..."
	@curl -f http://localhost:8000/health || echo "Backend is down"
	@curl -f http://localhost:3000 || echo "Frontend is down"
