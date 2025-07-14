# ocr2pdf

A robust shell script that converts images and PDFs to searchable PDFs using OCR (Optical Character Recognition).

## Features

- 🖼️ Supports multiple input formats: PDF, JPEG, PNG, TIFF, BMP, GIF, WEBP
- 🔍 Creates searchable PDFs with embedded text layer
- 🌍 Multi-language OCR support
- 🎨 Configurable DPI for quality control
- 🚀 Automatic dependency checking
- 🎯 Smart format detection
- 📊 File size comparison output
- 🐛 Debug mode with intermediate file preservation

## Installation

### Prerequisites

The script requires the following tools:
- **Ghostscript** - For PDF to TIFF conversion
- **ImageMagick** - For image format conversions
- **Tesseract** - For OCR processing

#### macOS (Homebrew)
```bash
brew install ghostscript imagemagick tesseract
```

#### Ubuntu/Debian
```bash
sudo apt-get update
sudo apt-get install ghostscript imagemagick tesseract-ocr
```

#### Fedora/RHEL
```bash
sudo dnf install ghostscript ImageMagick tesseract
```

### Script Installation

1. Clone this repository:
```bash
git clone https://github.com/yourusername/ocr2pdf.git
cd ocr2pdf
```

2. Make the script executable:
```bash
chmod +x ocr2pdf.sh
```

3. (Optional) Install globally:
```bash
sudo make install
# or manually:
sudo cp ocr2pdf.sh /usr/local/bin/ocr2pdf
```

## Usage

### Basic Usage
```bash
./ocr2pdf.sh input_file.jpg
# Creates: input_file_ocr.pdf
```

### Advanced Options
```bash
./ocr2pdf.sh [OPTIONS] input_file

Options:
  -o output.pdf    Specify output filename (default: input_basename_ocr.pdf)
  -l language      Tesseract language code (default: eng)
  -d dpi          DPI for conversion (default: 300)
  -k              Keep intermediate files for debugging
  -h              Show help message
```

### Examples

1. **Convert a scanned image to searchable PDF:**
```bash
./ocr2pdf.sh scan.jpg
```

2. **Convert with custom output name:**
```bash
./ocr2pdf.sh -o searchable_document.pdf scan.png
```

3. **Process a German document:**
```bash
# First install German language pack
brew install tesseract-lang  # macOS
# or
sudo apt-get install tesseract-ocr-deu  # Ubuntu

./ocr2pdf.sh -l deu german_document.pdf
```

4. **High-quality conversion:**
```bash
./ocr2pdf.sh -d 600 high_quality_scan.tiff
```

5. **Debug mode (keep temp files):**
```bash
./ocr2pdf.sh -k problematic_file.pdf
```

## Language Support

Tesseract supports over 100 languages. Common language codes:
- `eng` - English (default)
- `deu` - German
- `fra` - French
- `spa` - Spanish
- `ita` - Italian
- `por` - Portuguese
- `jpn` - Japanese
- `chi_sim` - Chinese (Simplified)
- `chi_tra` - Chinese (Traditional)

To see all available languages:
```bash
tesseract --list-langs
```

## How It Works

1. **Dependency Check**: Verifies all required tools are installed
2. **Format Detection**: Identifies input file type
3. **Conversion to TIFF**: 
   - PDFs: Uses Ghostscript to convert to TIFF
   - Images: Uses ImageMagick to convert to TIFF
4. **OCR Processing**: Tesseract analyzes the TIFF and creates a PDF with text layer
5. **Cleanup**: Removes temporary files (unless `-k` flag is used)

## Troubleshooting

### "Command not found" errors
Ensure all dependencies are installed:
```bash
which gs convert tesseract
```

### OCR quality issues
- Increase DPI: `./ocr2pdf.sh -d 600 file.pdf`
- Ensure good scan quality
- Try preprocessing the image with ImageMagick

### Language pack errors
Install the required language pack:
```bash
# macOS
brew install tesseract-lang

# Ubuntu
sudo apt-get install tesseract-ocr-[lang]
```

### Memory issues with large files
For very large PDFs, you may need to increase available memory or process pages individually.

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- [Tesseract OCR](https://github.com/tesseract-ocr/tesseract) by Google
- [Ghostscript](https://www.ghostscript.com/)
- [ImageMagick](https://imagemagick.org/)
