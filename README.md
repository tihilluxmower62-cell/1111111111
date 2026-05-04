# OpenClaw

OpenClaw — an open-source, extensible toolkit designed for flexibility and maintainability.

## Features

- Modular architecture with clear separation of concerns
- Extensible plugin system via core, api, and utils modules
- Built-in CLI support
- Comprehensive test suite with pytest
- CI/CD ready with GitHub Actions

## Project Structure

```
openclaw/
├── .github/                # GitHub-specific configurations
│   └── workflows/          # CI/CD pipeline definitions
├── docs/                   # Project documentation
├── src/
│   └── openclaw/           # Main package
│       ├── core/           # Core business logic
│       ├── api/            # API layer
│       └── utils/          # Shared utilities
├── tests/                  # Test suite
│   ├── conftest.py         # Shared pytest fixtures
│   ├── test_core.py
│   └── test_utils.py
├── .editorconfig           # Editor configuration
├── .gitignore              # Git ignore rules
├── LICENSE                 # License (MIT)
├── Makefile                # Common development commands
├── pyproject.toml          # Project metadata & build config
└── README.md               # This file
```

## Getting Started

### Prerequisites

- Python 3.10+
- Git

### Installation

```bash
# Clone the repository
git clone https://github.com/your-org/openclaw.git
cd openclaw

# Create a virtual environment
python -m venv .venv
source .venv/bin/activate  # Linux/macOS
# .venv\Scripts\activate   # Windows

# Install in development mode
pip install -e ".[dev]"
```

### Usage

```bash
# Run the CLI
openclaw --help

# Run tests
make test

# Run linter
make lint

# Format code
make format
```

## Development

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on how to contribute to this project.

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.
