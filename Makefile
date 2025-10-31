.PHONY: help install install-dev test format lint clean

help:
	@echo "Available commands:"
	@echo "  make install      - Install production dependencies"
	@echo "  make install-dev  - Install development dependencies"
	@echo "  make test         - Run tests with coverage"
	@echo "  make format       - Format code with black and isort"
	@echo "  make lint         - Run linters (flake8 and mypy)"
	@echo "  make clean        - Remove build artifacts and cache files"

install:
	pip install -r requirements.txt

install-dev:
	pip install -e ".[dev]"

test:
	pytest --cov=src --cov-report=term-missing --cov-report=html

format:
	black src tests
	isort src tests

lint:
	flake8 src tests
	mypy src

clean:
	rm -rf build dist *.egg-info
	rm -rf .pytest_cache .coverage htmlcov
	find . -type d -name __pycache__ -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete