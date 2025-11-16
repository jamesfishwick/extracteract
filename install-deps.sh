#!/bin/bash

# install-deps.sh - Automatically install dependencies for ocr2pdf
# Supports macOS, Linux distributions, and provides guidance for Windows

set -euo pipefail

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "ocr2pdf Dependency Installer"
echo "============================"

# Detect OS
if [[ "${OSTYPE}" == "darwin"* ]]; then
    # macOS
    echo -e "${GREEN}Detected macOS${NC}"
    
    if command -v brew >/dev/null 2>&1; then
        echo "Installing dependencies with Homebrew..."
        brew install ghostscript imagemagick tesseract
        echo -e "${GREEN}✓ Dependencies installed successfully!${NC}"
    elif command -v port >/dev/null 2>&1; then
        echo "Installing dependencies with MacPorts..."
        sudo port install ghostscript imagemagick tesseract
        echo -e "${GREEN}✓ Dependencies installed successfully!${NC}"
    else
        echo -e "${RED}Error: Neither Homebrew nor MacPorts found${NC}"
        echo "Please install Homebrew from https://brew.sh"
        exit 1
    fi
    
elif [[ "${OSTYPE}" == "linux-gnu"* ]]; then
    # Linux
    echo -e "${GREEN}Detected Linux${NC}"
    
    # Detect distribution
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        
        case "${ID}" in
            ubuntu|debian|linuxmint|pop|elementary|zorin)
                echo "Installing for Debian-based system..."
                sudo apt-get update
                sudo apt-get install -y ghostscript imagemagick tesseract-ocr
                ;;
            
            fedora|rhel|centos|rocky|alma)
                echo "Installing for Red Hat-based system..."
                if command -v dnf >/dev/null 2>&1; then
                    sudo dnf install -y ghostscript ImageMagick tesseract
                else
                    sudo yum install -y ghostscript ImageMagick tesseract
                fi
                ;;
            
            opensuse|suse)
                echo "Installing for openSUSE..."
                sudo zypper install -y ghostscript ImageMagick tesseract-ocr
                ;;
            
            arch|manjaro|endeavouros)
                echo "Installing for Arch-based system..."
                sudo pacman -S --noconfirm ghostscript imagemagick tesseract
                ;;
            
            alpine)
                echo "Installing for Alpine Linux..."
                sudo apk add ghostscript imagemagick tesseract-ocr
                ;;
            
            *)
                echo -e "${YELLOW}Warning: Unknown Linux distribution: ${ID}${NC}"
                echo "Please install manually: ghostscript, imagemagick, tesseract"
                exit 1
                ;;
        esac
        
        echo -e "${GREEN}✓ Dependencies installed successfully!${NC}"
    else
        echo -e "${RED}Error: Cannot detect Linux distribution${NC}"
        echo "Please install manually: ghostscript, imagemagick, tesseract"
        exit 1
    fi
    
elif [[ "${OSTYPE}" == "msys" ]] || [[ "${OSTYPE}" == "cygwin" ]]; then
    # Windows (Git Bash or Cygwin)
    echo -e "${YELLOW}Detected Windows environment${NC}"
    echo ""
    echo "For Windows, we recommend using WSL (Windows Subsystem for Linux):"
    echo "1. Install WSL2: https://docs.microsoft.com/en-us/windows/wsl/install"
    echo "2. Install Ubuntu from Microsoft Store"
    echo "3. Run this installer again inside WSL"
    echo ""
    echo "Alternatively, install these tools manually:"
    echo "- Ghostscript: https://www.ghostscript.com/releases/gsdnld.html"
    echo "- ImageMagick: https://imagemagick.org/script/download.php#windows"
    echo "- Tesseract: https://github.com/UB-Mannheim/tesseract/wiki"
    echo ""
    echo "Add each tool to your PATH after installation."
    exit 0
    
else
    echo -e "${RED}Error: Unsupported operating system: ${OSTYPE}${NC}"
    exit 1
fi

# Verify installation
echo ""
echo "Verifying installation..."
echo "========================"

missing_deps=()
command -v gs >/dev/null 2>&1 && echo -e "✓ Ghostscript found" || missing_deps+=("ghostscript")
command -v convert >/dev/null 2>&1 && echo -e "✓ ImageMagick found" || command -v magick >/dev/null 2>&1 && echo -e "✓ ImageMagick found" || missing_deps+=("imagemagick")
command -v tesseract >/dev/null 2>&1 && echo -e "✓ Tesseract found" || missing_deps+=("tesseract")

if [ ${#missing_deps[@]} -eq 0 ]; then
    echo ""
    echo -e "${GREEN}All dependencies installed successfully!${NC}"
    echo "You can now use: ./ocr2pdf.sh"
else
    echo ""
    echo -e "${RED}Missing dependencies: ${missing_deps[*]}${NC}"
    echo "Please install them manually and run this script again."
    exit 1
fi
