#!/bin/bash

# Setup script for Mood-Based Movie Recommendation System
set -e

echo "🎬 Setting up Mood-Based Movie Recommendation System..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check prerequisites
echo -e "\n${YELLOW}Checking prerequisites...${NC}"

# Check Python
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version | cut -d ' ' -f 2)
    echo -e "${GREEN}✓ Python $PYTHON_VERSION found${NC}"
else
    echo -e "${RED}✗ Python 3 not found. Please install Python 3.11+${NC}"
    exit 1
fi

# Check Node.js
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    echo -e "${GREEN}✓ Node.js $NODE_VERSION found${NC}"
else
    echo -e "${RED}✗ Node.js not found. Please install Node.js 20+${NC}"
    exit 1
fi

# Check Docker
if command -v docker &> /dev/null; then
    DOCKER_VERSION=$(docker --version | cut -d ' ' -f 3 | tr -d ',')
    echo -e "${GREEN}✓ Docker $DOCKER_VERSION found${NC}"
else
    echo -e "${YELLOW}⚠ Docker not found. Docker setup will be skipped.${NC}"
fi

# Create .env file
echo -e "\n${YELLOW}Setting up environment variables...${NC}"
if [ ! -f .env ]; then
    cp .env.example .env
    echo -e "${GREEN}✓ Created .env file${NC}"
    echo -e "${YELLOW}⚠ Please edit .env with your configuration${NC}"
else
    echo -e "${YELLOW}⚠ .env file already exists, skipping...${NC}"
fi

# Setup backend
echo -e "\n${YELLOW}Setting up backend...${NC}"
cd backend

# Create virtual environment
if [ ! -d ".venv" ]; then
    python3 -m venv .venv
    echo -e "${GREEN}✓ Created Python virtual environment${NC}"
fi

# Activate virtual environment
source .venv/bin/activate

# Install dependencies
echo -e "${YELLOW}Installing backend dependencies...${NC}"
pip install --upgrade pip
pip install -r requirements-dev.txt
echo -e "${GREEN}✓ Backend dependencies installed${NC}"

# Setup pre-commit hooks
pre-commit install
echo -e "${GREEN}✓ Pre-commit hooks installed${NC}"

cd ..

# Setup frontend
echo -e "\n${YELLOW}Setting up frontend...${NC}"
cd frontend

# Install dependencies
echo -e "${YELLOW}Installing frontend dependencies...${NC}"
npm install
echo -e "${GREEN}✓ Frontend dependencies installed${NC}"

cd ..

# Create required directories
echo -e "\n${YELLOW}Creating required directories...${NC}"
mkdir -p logs
mkdir -p Database/migrations
mkdir -p models
echo -e "${GREEN}✓ Directories created${NC}"

# Summary
echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}✓ Setup completed successfully!${NC}"
echo -e "${GREEN}========================================${NC}"
echo -e "\nNext steps:"
echo -e "1. Edit .env file with your configuration"
echo -e "2. Get API keys from TMDB (https://www.themoviedb.org/)"
echo -e "3. Start the development servers:"
echo -e "   ${YELLOW}make dev${NC} (or run backend and frontend separately)"
echo -e "\nFor Docker setup:"
echo -e "   ${YELLOW}docker-compose up -d${NC}"
echo -e "\nFor more information, see README.md"
