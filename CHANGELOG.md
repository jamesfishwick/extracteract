# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2025-01-14

### Added
- Initial release
- Support for multiple image formats (JPEG, PNG, TIFF, BMP, GIF, WEBP)
- PDF to searchable PDF conversion
- Multi-language OCR support
- Configurable DPI settings
- Debug mode with `-k` flag
- Automatic dependency checking
- Colored output for better UX
- Comprehensive error handling
- Installation via Makefile
- Test suite
- CI/CD with GitHub Actions
- ShellCheck linting configuration

### Formats Supported
- **Input**: PDF, JPEG, JPG, PNG, TIFF, TIF, BMP, GIF, WEBP
- **Output**: Searchable PDF

### Dependencies
- Ghostscript (PDF processing)
- ImageMagick (Image conversion)
- Tesseract OCR (Text recognition)

[Unreleased]: https://github.com/yourusername/ocr2pdf/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/yourusername/ocr2pdf/releases/tag/v1.0.0
