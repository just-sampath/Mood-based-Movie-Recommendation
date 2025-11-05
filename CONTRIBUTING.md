# Contributing to Mood-Based Movie Recommendation System

First off, thank you for considering contributing to this project! It's people like you that make this project great.

## Code of Conduct

This project and everyone participating in it is governed by our Code of Conduct. By participating, you are expected to uphold this code.

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check existing issues to avoid duplicates. When creating a bug report, include as many details as possible using the bug report template.

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion, include:
- A clear and descriptive title
- A detailed description of the proposed enhancement
- Explain why this enhancement would be useful

### Pull Requests

1. Fork the repo and create your branch from `main`
2. If you've added code that should be tested, add tests
3. Ensure the test suite passes
4. Make sure your code lints
5. Issue that pull request!

## Development Setup

### Backend Development

```bash
cd backend
python -m venv .venv
source .venv/bin/activate
pip install -r requirements-dev.txt
pre-commit install
```

### Frontend Development

```bash
cd frontend
npm install
```

## Style Guidelines

### Python Code Style

- Follow PEP 8
- Use Black for formatting (line length: 100)
- Use Ruff for linting
- Type hints are required for all functions
- Docstrings required for public functions

```python
def calculate_mood_score(text: str, model: str = "bert") -> float:
    """Calculate mood score from text input.

    Args:
        text: The input text to analyze
        model: The model to use for analysis (default: "bert")

    Returns:
        A float representing the mood score between 0 and 1

    Raises:
        ValueError: If text is empty
    """
    pass
```

### TypeScript/React Code Style

- Use functional components with hooks
- Use TypeScript for type safety
- Follow ESLint rules
- Use Prettier for formatting
- Use meaningful component and variable names

```typescript
interface MovieCardProps {
  movie: Movie
  onSelect: (id: string) => void
}

export const MovieCard: React.FC<MovieCardProps> = ({ movie, onSelect }) => {
  // Component implementation
}
```

### Git Commit Messages

- Use the present tense ("Add feature" not "Added feature")
- Use the imperative mood ("Move cursor to..." not "Moves cursor to...")
- Limit the first line to 72 characters
- Reference issues and pull requests liberally

Examples:
```
feat: add mood detection API endpoint
fix: resolve authentication token expiry issue
docs: update API documentation for /movies endpoint
test: add unit tests for recommendation engine
refactor: simplify mood-to-genre mapping logic
```

## Testing

### Backend Tests

```bash
cd backend
pytest tests/ --cov=src
```

### Frontend Tests

```bash
cd frontend
npm run test
```

### Integration Tests

```bash
docker-compose up -d
# Run integration tests
docker-compose down
```

## Documentation

- Update README.md for any user-facing changes
- Update API documentation for new endpoints
- Add inline comments for complex logic
- Update type definitions

## Review Process

1. Automated checks must pass (CI/CD pipeline)
2. Code review by at least one maintainer
3. All conversations must be resolved
4. Branch must be up to date with main

## Recognition

Contributors will be recognized in:
- README.md contributors section
- Release notes
- Project website (when available)

## Questions?

Feel free to:
- Open an issue with the "question" label
- Contact maintainers directly
- Join our community discussions

Thank you for contributing! 🎉
