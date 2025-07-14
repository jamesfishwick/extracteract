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
- **Bash** - Shell environment (included in macOS/Linux, requires setup on Windows)

### Platform-Specific Installation

#### macOS

**Using Homebrew:**
```bash
brew install ghostscript imagemagick tesseract
```

**Using MacPorts:**
```bash
sudo port install ghostscript imagemagick tesseract
```

#### Linux Distributions

**Ubuntu/Debian/Linux Mint:**
```bash
sudo apt-get update
sudo apt-get install ghostscript imagemagick tesseract-ocr
```

**Fedora/RHEL/CentOS:**
```bash
sudo dnf install ghostscript ImageMagick tesseract
# For older versions using yum:
sudo yum install ghostscript ImageMagick tesseract
```

**openSUSE:**
```bash
sudo zypper install ghostscript ImageMagick tesseract-ocr
```

**Arch Linux/Manjaro:**
```bash
sudo pacman -S ghostscript imagemagick tesseract
```

**Alpine Linux:**
```bash
sudo apk add ghostscript imagemagick tesseract-ocr
```

#### Windows

**Option 1: Windows Subsystem for Linux (WSL) - Recommended**

1. Install WSL2 following [Microsoft's guide](https://docs.microsoft.com/en-us/windows/wsl/install)
2. Install Ubuntu from the Microsoft Store
3. In WSL terminal, run:
```bash
sudo apt-get update
sudo apt-get install ghostscript imagemagick tesseract-ocr
```

**Option 2: Git Bash**

1. Install [Git for Windows](https://gitforwindows.org/) which includes Git Bash
2. Download and install Windows versions:
   - [Ghostscript for Windows](https://www.ghostscript.com/releases/gsdnld.html)
   - [ImageMagick for Windows](https://imagemagick.org/script/download.php#windows)
   - [Tesseract for Windows](https://github.com/UB-Mannheim/tesseract/wiki)
3. Add each tool to your PATH environment variable
4. Run the script in Git Bash

**Option 3: Cygwin**

1. Install [Cygwin](https://www.cygwin.com/)
2. During setup, select packages: ghostscript, ImageMagick, tesseract-ocr
3. Run the script in Cygwin terminal

**Note for Windows users:** The script uses Unix-style paths. When specifying file paths in Windows, use forward slashes (/) or Git Bash will convert them automatically.

### Script Installation

1. Clone this repository:
```bash
git clone https://github.com/yourusername/ocr2pdf.git
cd ocr2pdf
```

2. Install dependencies automatically:
```bash
./install-deps.sh
```

Or install dependencies manually using the platform-specific commands above.

3. Make the script executable (if needed):
```bash
chmod +x ocr2pdf.sh
```

4. (Optional) Install globally:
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

**macOS:**
```bash
brew install tesseract-lang
```

**Ubuntu/Debian:**
```bash
sudo apt-get install tesseract-ocr-[lang]
# Example: sudo apt-get install tesseract-ocr-deu
```

**Fedora/RHEL:**
```bash
sudo dnf install tesseract-langpack-[lang]
# Example: sudo dnf install tesseract-langpack-deu
```

**Arch Linux:**
```bash
sudo pacman -S tesseract-data-[lang]
# Example: sudo pacman -S tesseract-data-deu
```

**Windows:**
- WSL: Use the Ubuntu/Debian commands above
- Native: Download language files from [tessdata repository](https://github.com/tesseract-ocr/tessdata) and place in Tesseract's tessdata directory

### Memory issues with large files
For very large PDFs, you may need to increase available memory or process pages individually.

### Windows-specific issues

**"Command not found" in Git Bash:**
- Ensure tools are in PATH: `echo $PATH`
- Use full paths if needed: `/c/Program\ Files/gs/gs.exe`

**Path issues:**
```bash
# Windows path style (Git Bash auto-converts):
./ocr2pdf.sh C:/Users/username/Documents/scan.pdf

# Unix style (preferred):
./ocr2pdf.sh /c/Users/username/Documents/scan.pdf
```

**Line ending issues:**
If you get errors about `\r` characters:
```bash
# Convert line endings
sed -i 's/\r$//' ocr2pdf.sh
```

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
