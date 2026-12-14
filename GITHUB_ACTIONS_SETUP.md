# GitHub Actions Setup Guide

Set up automated CI/CD, testing, and releases using GitHub Actions.

## Quick Setup

GitHub Apps can't create workflow files directly. Run this script to set them up:

```bash
./scripts/setup-github-actions.sh
git add .github/workflows/
git commit -m "Add GitHub Actions workflows"
git push origin <your-branch-name>
```

## Manual Setup

If you prefer doing things the old-fashioned way:

1. **Create the workflows directory**:

   ```bash
   mkdir -p .github/workflows
   ```

1. **Copy the workflow files**:

   ```bash
   cp github-workflows/ci.yml .github/workflows/ci.yml
   cp github-workflows/release.yml .github/workflows/release.yml
   cp github-workflows/nightly.yml .github/workflows/nightly.yml
   ```

1. **Commit and push**:

   ```bash
   git add .github/workflows/
   git commit -m "Add GitHub Actions workflows"
   git push origin <branch-name>
   ```

## Workflow Overview

### 1. CI Workflow (`ci.yml`)

**Triggers**: Push or pull request to `main` or `develop`

**Features**:

- Tests on Python 3.8-3.12
- Runs on Linux, Windows, macOS
- Code quality checks (ruff, black, mypy)
- Security scanning (bandit, safety)
- Test coverage reporting
- Package building and verification
- Documentation building

### 2. Release Workflow (`release.yml`)

**Triggers**: Git tags matching `v*`

**Features**:

- Full testing across platforms
- Version detection from git tags
- Python package building (wheel + source)
- Binary builds for Linux, Windows, macOS
- PyPI publishing (with proper credentials)
- GitHub release creation with binaries
- Automatic release notes
- Post-release cleanup

### 3. Nightly Workflow (`nightly.yml`)

**Triggers**: Daily at 2 AM UTC + manual dispatch

**Features**:

- Extended test suite
- Performance benchmarks
- Memory usage checks
- Dependency audits
- Code complexity analysis
- Failure notifications via GitHub issues

## Repository Configuration

### Required Secrets

Add these in `Settings > Secrets and variables > Actions`:

1. **PYPI_API_TOKEN** (Required for releases)

   - Create at https://pypi.org/manage/account/token/
   - Scope: Entire account or specific project

1. **CODECOV_TOKEN** (Optional)

   - For better coverage reports
   - Get from https://codecov.io/

### Repository Settings

1. **Enable GitHub Actions**:

   - Go to `Settings > Actions > General`
   - Select "Allow all actions and reusable workflows"

1. **Configure Environments** (Optional):

   - Go to `Settings > Environments`
   - Create `release` environment with protection rules

1. **Branch Protection** (Recommended):

   - Go to `Settings > Branches`
   - Add rule for `main`
   - Enable "Require status checks to pass before merging"
   - Select CI checks as required

## Git Tag-Based Releases

Semantic versioning through git tags.

### Creating a Release

```bash
# Tag and push manually
git tag -a v1.0.0 -m "Release version 1.0.0"
git push origin v1.0.0

# Or use the release script
./scripts/release.sh
```

### Tag Format

- **Release tags**: `v1.0.0`, `v2.1.3`
- **Pre-release tags**: `v1.0.0-alpha`, `v1.0.0-beta.1`
- **Development versions**: Auto-generated between releases

### Version Detection

The system figures out versions automatically:

- **Tagged commits**: Clean version (e.g., `1.0.0`)
- **Between releases**: Development version (e.g., `1.0.1.dev3+g1234567`)
- **Dirty working tree**: Adds `.dirty` suffix

## Binary Releases

Release workflow builds binaries for:

- **Linux**: `huehoppy-linux-x86_64`
- **Windows**: `huehoppy-windows-x86_64.exe`
- **macOS**: `huehoppy-macos-x86_64`

### Binary Features

- Single-file executables
- No Python installation needed
- All dependencies included
- Cross-platform compatible
- SHA256 checksums provided

## Testing Strategy

### CI Testing Matrix

- **Python versions**: 3.8, 3.9, 3.10, 3.11, 3.12
- **Operating systems**: Ubuntu, Windows, macOS
- **Reduced matrix**: Older Python versions only tested on Linux

### Test Categories

1. **Unit Tests**: Component-level testing
1. **Integration Tests**: End-to-end workflows
1. **CLI Tests**: Command-line interface
1. **Security Tests**: Vulnerability scanning
1. **Performance Tests**: Benchmarks and profiling

### Coverage Requirements

- **Minimum**: 85%
- **Reports**: HTML, XML, terminal output
- **Upload**: Codecov integration

## Troubleshooting

### Common Issues

1. **Workflow permission errors**:

   - Check repository settings
   - Verify secrets are configured
   - Review branch protection rules

1. **PyPI upload failures**:

   - Confirm PYPI_API_TOKEN is correct
   - Check package name availability
   - Validate version format

1. **Binary build failures**:

   - Review PyInstaller config
   - Verify dependencies are included
   - Check platform-specific problems

### Debugging

1. **Check workflow logs**:

   - Go to `Actions` tab
   - Click failed workflow
   - Review step output

1. **Test locally**:

   ```bash
   ./scripts/test.sh
   ./scripts/build.sh
   ./scripts/build-binaries.sh
   ```

1. **Validate workflows**:

   ```bash
   # Install act for local testing
   curl https://raw.githubusercontent.com/nektos/act/master/install.sh | sudo bash

   # Run workflows locally
   act -j test
   ```

## Security Considerations

1. **Secrets Management**:

   - Use repository secrets
   - Never commit tokens or keys
   - Environment-specific secrets when possible

1. **Dependency Scanning**:

   - bandit for code security
   - safety for dependency vulnerabilities
   - Regular dependency updates

1. **Code Signing** (Future):

   - Binary signing
   - Certificate management
   - Trust verification

## Maintenance

### Regular Tasks

1. **Update dependencies**:

   - Monitor security advisories
   - Update action versions
   - Test compatibility

1. **Monitor workflows**:

   - Track failure rates
   - Optimize build times
   - Update test matrix

1. **Review releases**:

   - Verify binary functionality
   - Check release notes
   - Monitor downloads

### Workflow Updates

When changing workflows:

1. Test in feature branch
1. Use `workflow_dispatch` for manual testing
1. Update documentation
1. Notify team members

## Support

For GitHub Actions issues:

1. Check workflow logs
1. Review this documentation
1. Create issue with details
1. Include relevant log excerpts

Workflows handle most failures gracefully. They provide comprehensive testing and automated releases while keeping things secure and reliable.
