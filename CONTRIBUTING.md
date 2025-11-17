# Contributing to extracteract

Thank you for your interest in contributing to extracteract! This document provides guidelines for contributing to the project.

## Code of Conduct

- Be respectful and inclusive
- Welcome newcomers and help them get started
- Focus on constructive criticism

## How to Contribute

### Reporting Issues

1. Check if the issue already exists
2. Provide a clear description of the problem
3. Include steps to reproduce
4. Mention your OS and dependency versions

### Submitting Pull Requests

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Run tests and linting:
   ```bash
   make test
   make lint
   ```
5. Commit with a clear message
6. Push to your fork
7. Open a pull request

### Development Setup

1. Clone your fork:
   ```bash
   git clone https://github.com/yourusername/extracteract.git
   cd extracteract
   ```

2. Install dependencies:
   ```bash
   # macOS
   brew install ghostscript imagemagick tesseract shellcheck

   # Ubuntu/Debian
   sudo apt-get install ghostscript imagemagick tesseract-ocr shellcheck
   ```

3. Run tests:
   ```bash
   make test
   ```

## Style Guide

### Shell Script Guidelines

- Use `bash` shell explicitly
- Set `set -euo pipefail` for error handling
- Use meaningful variable names
- Add comments for complex logic
- Follow ShellCheck recommendations

### Commit Messages

- Use present tense ("Add feature" not "Added feature")
- Use imperative mood ("Move cursor to..." not "Moves cursor to...")
- Limit first line to 72 characters
- Reference issues and pull requests

Example:
```
Add support for HEIC image format

- Add HEIC to supported formats list
- Update documentation
- Add test case

Fixes #123
```

## Testing

- Add tests for new features
- Ensure all tests pass before submitting PR
- Test on multiple platforms if possible

## Documentation

- Update README.md for new features
- Add examples for new options
- Keep documentation clear and concise

## Questions?

Feel free to open an issue for any questions about contributing!
