# Development Guide for huehoppy

This document explains how to set up the development environment, run tests, create releases, and contribute to huehoppy.

## Quick Start

1. **Clone the repository**

   ```bash
   git clone https://github.com/terragonlabs/huehoppy.git
   cd huehoppy
   ```

1. **Set up development environment**

   ```bash
   ./scripts/dev-setup.sh
   ```

1. **Activate virtual environment**

   ```bash
   source venv/bin/activate
   ```

1. **Run tests**

   ```bash
   ./scripts/test.sh
   ```

1. **Set up GitHub Actions** (optional)

   ```bash
   ./scripts/setup-github-actions.sh
   ```

## Development Environment Setup

### Prerequisites

- Python 3.8 or higher
- Git
- Make (optional)

### Manual Setup

If you prefer manual setup over `dev-setup.sh`:

```bash
python -m venv venv
source venv/bin/activate
pip install -e ".[dev,test,all]"
pre-commit install
chmod +x scripts/*.sh
```

## Git Tag-based Versioning

This project uses `setuptools-scm` for automatic version management based on git tags.

### How It Works

1. **Version Detection**: Version determined from git tags
1. **Development Versions**: Include commit hash between releases
1. **Release Versions**: Clean versions from tags (e.g., `1.0.0`)

### Version Examples

- `1.0.0` - Release from tag `v1.0.0`
- `1.0.1.dev3+g1234567` - 3 commits after v1.0.0
- `1.0.1.dev3+g1234567.dirty` - Uncommitted changes present

### Creating Releases

Use the release script:

```bash
./scripts/release.sh
```

This will:

1. Run all tests
1. Build the package
1. Create a git tag
1. Push to remote
1. Upload to PyPI (if configured)
1. Create GitHub release

### Manual Release Process

Manual release steps:

```bash
git status  # Ensure clean working directory
git tag -a v1.0.0 -m "Release version 1.0.0"
git push origin v1.0.0
./scripts/build.sh
./scripts/test.sh
twine upload dist/*
```

## Testing

### Running Tests

```bash
./scripts/test.sh           # Run all tests
pytest tests/test_core.py -v  # Run specific test file
pytest --cov=huehoppy --cov-report=html  # Run with coverage
pytest tests/test_integration.py -v  # Run integration tests only
```

### Test Categories

- **Unit Tests**: Individual components (`test_core.py`, `test_algorithms.py`)
- **Integration Tests**: End-to-end workflows (`test_integration.py`)
- **CLI Tests**: Command-line interface (`test_cli.py`)

### Writing Tests

1. **Test Structure**: Follow existing patterns in `tests/`
1. **Fixtures**: Use fixtures from `conftest.py`
1. **Naming**: Descriptive names explaining what's tested
1. **Coverage**: Aim for >85% test coverage

## Building

### Python Package

```bash
./scripts/build.sh
```

Creates:

- Source distribution (`.tar.gz`)
- Wheel distribution (`.whl`)

### Binary Executables

```bash
./scripts/build-binaries.sh
```

Creates platform-specific binaries using PyInstaller.

### Docker Images

```bash
docker build -t huehoppy:latest .  # Build Docker image
docker run --rm huehoppy:latest --help  # Run in container
```

## Continuous Integration

### GitHub Actions Setup

GitHub security restrictions prevent automatic workflow creation. Set up manually:

```bash
./scripts/setup-github-actions.sh
# Or manually:
mkdir -p .github/workflows
cp github-workflows/*.yml .github/workflows/
git add .github/workflows/
git commit -m "Add GitHub Actions workflows"
git push origin <branch-name>
```

See [GITHUB_ACTIONS_SETUP.md](GITHUB_ACTIONS_SETUP.md) for detailed instructions.

### GitHub Actions Workflows

Three main workflows:

1. **CI Workflow** (`.github/workflows/ci.yml`)

   - Runs on push/PR to main/develop
   - Tests multiple Python versions and platforms
   - Linting, type checking, security scans
   - Documentation building

1. **Release Workflow** (`.github/workflows/release.yml`)

   - Triggered by git tags
   - Builds packages and binaries
   - Uploads to PyPI
   - Creates GitHub releases

1. **Nightly Workflow** (`.github/workflows/nightly.yml`)

   - Runs comprehensive tests daily
   - Dependency auditing
   - Performance benchmarking

### Local CI Testing

Test CI pipeline locally with `act`:

```bash
curl https://raw.githubusercontent.com/nektos/act/master/install.sh | sudo bash
act -j test
```

## Code Quality

### Pre-commit Hooks

Pre-commit hooks run before each commit:

- **ruff**: Linting and code style
- **black**: Code formatting
- **mypy**: Type checking
- **bandit**: Security analysis
- **isort**: Import sorting

### Manual Quality Checks

```bash
ruff check huehoppy tests      # Linting
black huehoppy tests           # Formatting
mypy huehoppy                  # Type checking
bandit -r huehoppy/            # Security scan
```

## Project Structure

```
huehoppy/
├── huehoppy/                   # Main package
│   ├── __init__.py
│   ├── cli.py                  # Command-line interface
│   ├── core/                   # Core framework
│   │   ├── __init__.py
│   │   ├── base.py            # Base classes
│   │   ├── manager.py         # Algorithm manager
│   │   └── pipeline.py        # Pipeline system
│   └── algorithms/            # Algorithm implementations
│       ├── __init__.py
│       └── reinhard/          # Example algorithm
├── tests/                     # Test suite
├── scripts/                   # Build and utility scripts
├── .github/workflows/         # GitHub Actions
├── docs/                      # Documentation
├── pyproject.toml            # Project configuration
├── .pre-commit-config.yaml   # Pre-commit hooks
└── README.md                 # Project overview
```

## Adding New Algorithms

1. **Create algorithm directory**:

   ```bash
   mkdir huehoppy/algorithms/my_algorithm
   ```

1. **Implement algorithm**:

   ```python
   # huehoppy/algorithms/my_algorithm/algorithm.py
   from huehoppy.core.base import ColorTransferAlgorithm, AlgorithmMetadata

   class Algorithm(ColorTransferAlgorithm):
       @classmethod
       def get_metadata(cls):
           return AlgorithmMetadata(
               name="My Algorithm",
               description="Description of my algorithm",
               author="Your Name",
               version="1.0.0"
           )
       
       def transfer(self, source, reference, **kwargs):
           # Your implementation here
           return result
   ```

1. **Create `__init__.py`**:

   ```python
   # huehoppy/algorithms/my_algorithm/__init__.py
   from .algorithm import Algorithm

   __all__ = ["Algorithm"]
   ```

1. **Add tests**:

   ```python
   # tests/test_my_algorithm.py
   def test_my_algorithm():
       # Test your algorithm
       pass
   ```

## Documentation

### Building Documentation

```bash
pip install -e ".[docs]"  # Install documentation dependencies
sphinx-build -b html docs/ docs/_build/html/  # Build documentation
```

### Writing Documentation

- Use clear, concise language
- Include code examples
- Add docstrings to all public functions
- Update README.md for user-facing changes

## Troubleshooting

### Common Issues

1. **Import Errors**: Install in development mode (`pip install -e .`)
1. **Test Failures**: Check dependencies (`pip install -e ".[test]"`)
1. **Binary Build Failures**: Ensure PyInstaller is installed
1. **Version Detection Issues**: Use proper tag format (`vX.Y.Z`)

### Getting Help

- Check existing [Issues](https://github.com/terragonlabs/huehoppy/issues)
- Create new issue with detailed information
- Include error messages and system info

## Contributing

1. Fork the repository
1. Create feature branch
1. Make changes
1. Add tests
1. Ensure all tests pass
1. Submit pull request

### Pull Request Guidelines

- Clear description of changes
- Tests for new features
- Documentation updates
- Follow existing code style
- Link relevant issues

## Release Process

### Semantic Versioning

We follow [Semantic Versioning](https://semver.org/):

- **MAJOR**: Breaking changes
- **MINOR**: New features (backward compatible)
- **PATCH**: Bug fixes (backward compatible)

### Release Checklist

- [ ] All tests pass
- [ ] Documentation updated
- [ ] CHANGELOG.md updated
- [ ] Version tag created
- [ ] PyPI package uploaded
- [ ] GitHub release created
- [ ] Binaries built and uploaded

## Performance Considerations

- Use numpy operations
- Avoid unnecessary array copying
- Profile for bottlenecks
- Consider memory usage for large images
- Test with realistic image sizes

## Security

- Never commit secrets or API keys
- Use security scanning tools
- Follow security best practices
- Report security issues privately

This guide should provide everything needed to contribute to huehoppy effectively.
