.PHONY: install dev test lint format typecheck clean help

help: ## Show this help message
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

install: ## Install the package
	pip install -e .

dev: ## Install with development dependencies
	pip install -e ".[dev]"

test: ## Run the test suite
	pytest $(args)

test-cov: ## Run tests with coverage report
	pytest --cov=openclaw --cov-report=term-missing --cov-report=html

lint: ## Run the linter
	ruff check src tests

format: ## Format code with ruff
	ruff format src tests
	ruff check --fix src tests

typecheck: ## Run type checking
	mypy src/openclaw

clean: ## Remove build artifacts and caches
	rm -rf build/ dist/ *.egg-info src/*.egg-info
	find . -type d -name __pycache__ -exec rm -rf {} +
	find . -type d -name .pytest_cache -exec rm -rf {} +
	find . -type d -name .mypy_cache -exec rm -rf {} +
	find . -type d -name .ruff_cache -exec rm -rf {} +
	rm -rf htmlcov/ .coverage
