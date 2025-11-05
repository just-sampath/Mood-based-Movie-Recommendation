# 🎬 Mood-Based Movie Recommendation System

[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)
[![Python 3.11+](https://img.shields.io/badge/python-3.11+-blue.svg)](https://www.python.org/downloads/)
[![Node.js 20+](https://img.shields.io/badge/node.js-20+-green.svg)](https://nodejs.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.115+-009688.svg)](https://fastapi.tiangolo.com)
[![Next.js](https://img.shields.io/badge/Next.js-15+-black.svg)](https://nextjs.org)
[![CI/CD](https://github.com/yourusername/mood-based-movie-recommendation/workflows/CI/CD%20Pipeline/badge.svg)](https://github.com/yourusername/mood-based-movie-recommendation/actions)

An intelligent movie recommendation system that analyzes your current mood and suggests personalized movie recommendations. Built with cutting-edge AI/ML technologies, this system uses sentiment analysis and advanced recommendation algorithms to provide the perfect movie for your emotional state.

## ✨ Features

- 🎭 **AI-Powered Mood Detection**: Advanced sentiment analysis using BERT transformers
- 🎯 **Personalized Recommendations**: Hybrid recommendation system combining collaborative and content-based filtering
- 🚀 **Modern Tech Stack**: FastAPI backend with Next.js 19 frontend
- 🔐 **Secure Authentication**: JWT-based authentication with bcrypt password hashing
- 📊 **User Analytics**: Track viewing history and mood patterns
- 🎨 **Beautiful UI**: Modern, responsive design with dark mode support
- ⚡ **High Performance**: Async Python with Redis caching
- 🐳 **Docker Support**: Containerized development and production environments
- 🧪 **Comprehensive Testing**: Unit, integration, and E2E tests
- 📈 **Monitoring**: Built-in logging and Sentry error tracking

## 🏗️ Architecture

```
┌─────────────────┐         ┌──────────────────┐         ┌─────────────────┐
│   Next.js 19    │────────▶│  FastAPI Backend │────────▶│   PostgreSQL    │
│   Frontend      │         │     (Python)     │         │    Database     │
└─────────────────┘         └──────────────────┘         └─────────────────┘
                                     │
                                     │
                            ┌────────┴────────┐
                            │                 │
                      ┌─────▼─────┐    ┌─────▼─────┐
                      │   Redis   │    │  Celery   │
                      │   Cache   │    │  Workers  │
                      └───────────┘    └───────────┘
```

## 🛠️ Technology Stack

### Backend
- **Framework**: FastAPI 0.115+ (async Python web framework)
- **Language**: Python 3.11+
- **Database**: PostgreSQL 16+ with SQLAlchemy 2.0
- **Cache**: Redis 7+
- **Task Queue**: Celery 5.4+
- **ML/AI**:
  - Transformers 4.46+ (Hugging Face)
  - PyTorch 2.5+
  - Scikit-learn 1.6+
  - NLTK, SpaCy, TextBlob, VADER for NLP
  - LightFM, Surprise for recommendations

### Frontend
- **Framework**: Next.js 15+ with React 19
- **Language**: TypeScript 5.6+
- **Styling**: Tailwind CSS 3.4+
- **State Management**: Zustand 5.0+
- **Data Fetching**: TanStack Query (React Query) 5.59+
- **Form Handling**: React Hook Form 7.53+ with Zod validation
- **UI Components**: Shadcn/ui with Radix UI
- **Animations**: Framer Motion 11+

### DevOps
- **Containerization**: Docker & Docker Compose
- **CI/CD**: GitHub Actions
- **Code Quality**: Black, Ruff, ESLint, Prettier
- **Testing**: Pytest, Jest, Testing Library
- **Monitoring**: Loguru, Sentry

## 📋 Prerequisites

- Python 3.11 or higher
- Node.js 20 or higher
- Docker and Docker Compose (for containerized setup)
- PostgreSQL 16+ (if running without Docker)
- Redis 7+ (if running without Docker)

## 🚀 Quick Start

### Option 1: Docker (Recommended)

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/Mood-based-Movie-Recommendation.git
   cd Mood-based-Movie-Recommendation
   ```

2. **Set up environment variables**
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

3. **Start the application**
   ```bash
   docker-compose up -d
   ```

4. **Access the application**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:8000
   - API Documentation: http://localhost:8000/docs

### Option 2: Local Development

#### Backend Setup

1. **Navigate to backend directory**
   ```bash
   cd backend
   ```

2. **Create virtual environment**
   ```bash
   python -m venv .venv
   source .venv/bin/activate  # On Windows: .venv\Scripts\activate
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements-dev.txt
   ```

4. **Set up database**
   ```bash
   # Make sure PostgreSQL is running
   alembic upgrade head
   ```

5. **Run the backend**
   ```bash
   uvicorn src.main:app --reload --host 0.0.0.0 --port 8000
   ```

#### Frontend Setup

1. **Navigate to frontend directory**
   ```bash
   cd frontend
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up environment variables**
   ```bash
   cp .env.example .env.local
   # Edit .env.local with your configuration
   ```

4. **Run the development server**
   ```bash
   npm run dev
   ```

## 📁 Project Structure

```
Mood-based-Movie-Recommendation/
├── backend/                    # Python FastAPI backend
│   ├── src/
│   │   ├── api/               # API routes and endpoints
│   │   ├── models/            # Database models
│   │   ├── services/          # Business logic
│   │   ├── database/          # Database configuration
│   │   ├── ml/                # ML models and algorithms
│   │   └── utils/             # Utility functions
│   ├── tests/                 # Backend tests
│   ├── pyproject.toml         # Poetry configuration
│   ├── requirements.txt       # Python dependencies
│   └── alembic.ini           # Database migration config
├── frontend/                  # Next.js React frontend
│   ├── src/
│   │   ├── components/       # React components
│   │   ├── pages/            # Next.js pages
│   │   ├── hooks/            # Custom React hooks
│   │   ├── services/         # API services
│   │   └── utils/            # Utility functions
│   ├── package.json          # Node dependencies
│   └── tsconfig.json         # TypeScript config
├── config/                    # Configuration files
├── data/                      # Sample data and mappings
├── docs/                      # Documentation
├── scripts/                   # Utility scripts
├── Database/                  # Database files (gitignored)
├── .github/                   # GitHub Actions workflows
├── docker-compose.yml         # Docker Compose configuration
├── Dockerfile.backend         # Backend Docker image
├── Dockerfile.frontend        # Frontend Docker image
├── .env.example              # Environment variables template
└── README.md                 # This file
```

## 🎯 How It Works

### 1. Mood Detection
The system uses multiple NLP techniques to analyze user input:
- **BERT Transformers**: Fine-tuned DistilBERT for emotion classification
- **VADER**: Sentiment intensity analyzer for social media text
- **TextBlob**: Simple sentiment polarity detection
- **Ensemble Approach**: Combines multiple models for better accuracy

### 2. Movie Recommendation
Hybrid recommendation system combining:
- **Collaborative Filtering**: Uses LightFM to find users with similar tastes
- **Content-Based Filtering**: Matches movies to mood-genre mappings
- **Mood-Aware Ranking**: Adjusts recommendations based on detected mood intensity

### 3. Personalization
- Tracks user viewing history
- Learns from user ratings and feedback
- Adapts to individual mood-movie preferences over time

## 🧪 Testing

### Backend Tests
```bash
cd backend
pytest tests/ --cov=src --cov-report=html
```

### Frontend Tests
```bash
cd frontend
npm run test:coverage
```

### E2E Tests
```bash
npm run test:e2e
```

## 🔧 Configuration

### Environment Variables

See `.env.example` for all available configuration options:

- **Application**: APP_NAME, ENVIRONMENT, DEBUG
- **Database**: DATABASE_URL, REDIS_URL
- **Authentication**: JWT_SECRET_KEY, ACCESS_TOKEN_EXPIRE_MINUTES
- **External APIs**: TMDB_API_KEY, OMDB_API_KEY
- **ML Models**: EMOTION_MODEL_NAME, MODEL_CACHE_DIR
- **Monitoring**: SENTRY_DSN, LOG_LEVEL

### External API Keys

To use movie data from external sources:

1. **TMDB (The Movie Database)**
   - Sign up at https://www.themoviedb.org/
   - Get API key from https://www.themoviedb.org/settings/api
   - Add to `.env`: `TMDB_API_KEY=your_key_here`

2. **OMDB (Optional)**
   - Get API key from http://www.omdbapi.com/apikey.aspx
   - Add to `.env`: `OMDB_API_KEY=your_key_here`

## 📚 API Documentation

Once the backend is running, visit:
- **Swagger UI**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

### Key Endpoints

```
POST   /api/v1/auth/register      - Register new user
POST   /api/v1/auth/login         - Login user
GET    /api/v1/user/profile       - Get user profile
POST   /api/v1/mood/detect        - Detect mood from text
GET    /api/v1/movies/recommend   - Get movie recommendations
GET    /api/v1/movies/{id}        - Get movie details
POST   /api/v1/movies/{id}/rate   - Rate a movie
GET    /api/v1/user/history       - Get viewing history
```

## 🤝 Contributing

We welcome contributions! Please see our contributing guidelines:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Style
- Python: Black (line length 100) + Ruff
- TypeScript: ESLint + Prettier
- Pre-commit hooks enforce style automatically

## 📝 License

This project is licensed under the GNU General Public License v3.0 - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [TMDB](https://www.themoviedb.org/) for movie data
- [Hugging Face](https://huggingface.co/) for transformer models
- [FastAPI](https://fastapi.tiangolo.com/) for the excellent web framework
- [Next.js](https://nextjs.org/) for the React framework

## 📮 Contact

- GitHub: [@yourusername](https://github.com/yourusername)
- Email: your.email@example.com

## 🗺️ Roadmap

- [x] Project setup and architecture
- [ ] Core mood detection implementation
- [ ] Basic recommendation engine
- [ ] User authentication system
- [ ] Frontend UI components
- [ ] Database schema and migrations
- [ ] API endpoints implementation
- [ ] Testing suite
- [ ] Deployment configuration
- [ ] Mobile app (React Native)
- [ ] Real-time mood detection via webcam
- [ ] Social features (share recommendations)
- [ ] Multi-language support

---

**Made with ❤️ for movie lovers everywhere**
