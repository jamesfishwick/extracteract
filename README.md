# extracteract

Extract text from images and PDFs using Tesseract OCR. Creates searchable PDFs.

## What it does

Supports PDF, JPEG, PNG, TIFF, BMP, GIF, and WEBP files. Runs OCR, embeds the text layer, outputs a searchable PDF. You can set the language, adjust DPI for quality, and keep intermediate files for debugging.

The script checks dependencies automatically and handles format detection.

## Installation

You need three tools:

- **Tesseract** - does the OCR (required)
- **Ghostscript** - converts PDFs to TIFF (required for PDF inputs)
- **ImageMagick** - not needed for basic image OCR (optional)

### Quick install

Run the install script:

```bash
git clone https://github.com/jamesfishwick/extracteract.git
cd extracteract
./install-deps.sh
```

The installer handles macOS (Homebrew or MacPorts), Linux (Ubuntu, Fedora, Arch, Alpine, openSUSE), and gives you guidance for Windows.

### Manual install

**macOS:**
```bash
brew install ghostscript imagemagick tesseract
```

**Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install ghostscript imagemagick tesseract-ocr
```

**Fedora/RHEL:**
```bash
sudo dnf install ghostscript ImageMagick tesseract
```

**Arch:**
```bash
sudo pacman -S ghostscript imagemagick tesseract
```

**Windows:**
Use WSL2. Install Ubuntu from the Microsoft Store, then run the Ubuntu commands above. Or install [Git Bash](https://gitforwindows.org/) and grab Windows versions of [Ghostscript](https://www.ghostscript.com/releases/gsdnld.html), [ImageMagick](https://imagemagick.org/script/download.php#windows), and [Tesseract](https://github.com/UB-Mannheim/tesseract/wiki). Add them to your PATH.

Make the script executable:
```bash
chmod +x extracteract.sh
```

Install globally (optional):
```bash
sudo make install
# or: sudo cp extracteract.sh /usr/local/bin/extracteract
```

## Usage

Basic:
```bash
./extracteract.sh scan.jpg
# Creates: scan_ocr.pdf
```

With options:
```bash
./extracteract.sh -o output.pdf -l deu -d 600 input.pdf
```

Options:
- `-o filename` - custom output name (default: input_basename_ocr.pdf)
- `-l code` - language code (default: eng)
- `-d number` - DPI for conversion (default: 300, range: 72-1200)
- `-k` - keep temp files for debugging
- `-h` - help

### Examples

German document:
```bash
# Install German language pack first
brew install tesseract-lang  # macOS
sudo apt-get install tesseract-ocr-deu  # Ubuntu

./extracteract.sh -l deu german_doc.pdf
```

High quality scan:
```bash
./extracteract.sh -d 600 scan.tiff
```

Debug mode:
```bash
./extracteract.sh -k problem_file.pdf
```

## Language support

Tesseract handles 100+ languages. Common codes:

- `eng` - English (default)
- `deu` - German
- `fra` - French
- `spa` - Spanish
- `jpn` - Japanese
- `chi_sim` - Chinese Simplified

See all available:
```bash
tesseract --list-langs
```

## How it works

1. Checks dependencies
2. Detects input format
3. Converts PDFs to TIFF using Ghostscript (images go straight to Tesseract)
4. Runs OCR, creates searchable PDF with embedded text
5. Cleans up temp files (unless you used `-k`)

## Troubleshooting

**"Command not found"**

Check what's installed:
```bash
which gs convert tesseract
```

**OCR quality is bad**

Try higher DPI:
```bash
./extracteract.sh -d 600 file.pdf
```

**Missing language pack**

Install it:
```bash
brew install tesseract-lang  # macOS
sudo apt-get install tesseract-ocr-deu  # Ubuntu (replace 'deu' with your language)
```

**Windows path issues in Git Bash**

Use forward slashes:
```bash
./extracteract.sh C:/Users/you/scan.pdf
# Or Unix style:
./extracteract.sh /c/Users/you/scan.pdf
```

**Line ending errors (`\r` characters)**

Convert to Unix format:
```bash
sed -i 's/\r$//' extracteract.sh
```

## License

MIT - see [LICENSE](LICENSE)

Built with [Tesseract OCR](https://github.com/tesseract-ocr/tesseract), [Ghostscript](https://www.ghostscript.com/), and [ImageMagick](https://imagemagick.org/).
