#!/bin/bash

# ocr2pdf.sh - Convert any image or PDF to an OCR'd PDF
# Dependencies: ghostscript, imagemagick, tesseract

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check dependencies
check_deps() {
    local missing_deps=()
    
    command -v gs >/dev/null 2>&1 || missing_deps+=("ghostscript")
    command -v convert >/dev/null 2>&1 && echo -n || command -v magick >/dev/null 2>&1 || missing_deps+=("imagemagick")
    command -v tesseract >/dev/null 2>&1 || missing_deps+=("tesseract")
    
    if [ ${#missing_deps[@]} -ne 0 ]; then
        echo -e "${RED}Error: Missing dependencies: ${missing_deps[*]}${NC}"
        echo "Install with: brew install ${missing_deps[*]}"
        exit 1
    fi
}

# Usage
usage() {
    echo "Usage: $0 [-o output.pdf] [-l language] [-d dpi] input_file"
    echo ""
    echo "Options:"
    echo "  -o output.pdf    Output filename (default: input_basename_ocr.pdf)"
    echo "  -l language      Tesseract language (default: eng)"
    echo "  -d dpi          DPI for conversion (default: 300)"
    echo "  -k              Keep intermediate files"
    echo "  -h              Show this help"
    echo ""
    echo "Supported formats: PDF, JPEG, JPG, PNG, TIFF, TIF, BMP, GIF, WEBP"
    exit 1
}

# Main function
# Global variable for trap access
keep_temp=false

main() {
    local input_file=""
    local output_file=""
    local language="eng"
    local dpi="300"
    
    # Parse arguments
    while getopts "o:l:d:kh" opt; do
        case ${opt} in
            o) output_file="${OPTARG}" ;;
            l) language="${OPTARG}" ;;
            d) dpi="${OPTARG}" ;;
            k) keep_temp=true ;;
            h) usage ;;
            *) usage ;;
        esac
    done
    shift $((OPTIND-1))

    # Validate DPI parameter
    if ! [[ "${dpi}" =~ ^[0-9]+$ ]] || [ "${dpi}" -lt 72 ] || [ "${dpi}" -gt 1200 ]; then
        echo -e "${RED}Error: DPI must be a number between 72 and 1200${NC}"
        echo "Current value: ${dpi}"
        exit 1
    fi

    # Validate language parameter (alphanumeric, underscore, and hyphen only)
    if ! [[ "${language}" =~ ^[a-zA-Z0-9_-]+$ ]]; then
        echo -e "${RED}Error: Invalid language code format${NC}"
        echo "Language codes should contain only letters, numbers, underscores, and hyphens"
        echo "Current value: ${language}"
        exit 1
    fi

    # Check input file
    if [ $# -eq 0 ]; then
        echo -e "${RED}Error: No input file specified${NC}"
        usage
    fi

    input_file="$1"

    # Validate input file exists and is readable
    if [ ! -f "$input_file" ]; then
        echo -e "${RED}Error: File '$input_file' not found${NC}"
        exit 1
    fi

    if [ ! -r "$input_file" ]; then
        echo -e "${RED}Error: File '$input_file' is not readable${NC}"
        exit 1
    fi

    # Get absolute path and validate it's safe
    input_file=$(realpath "$input_file" 2>/dev/null || readlink -f "$input_file" 2>/dev/null || echo "$input_file")

    # Set default output filename if not specified
    if [ -z "$output_file" ]; then
        base_name=$(basename "$input_file" | sed 's/\.[^.]*$//')
        output_file="${base_name}_ocr.pdf"
    fi

    # Validate output path doesn't contain path traversal attempts
    if [[ "$output_file" == *".."* ]] || [[ "$output_file" == "/"* ]]; then
        echo -e "${RED}Error: Output path must be relative and cannot contain '..'${NC}"
        echo "Provided: $output_file"
        exit 1
    fi
    
    # Get file extension (lowercase)
    ext=$(echo "${input_file##*.}" | tr '[:upper:]' '[:lower:]')
    
    # Create temp directory
    temp_dir=$(mktemp -d)
    trap '[ "$keep_temp" = false ] && rm -rf "$temp_dir"' EXIT
    
    echo -e "${GREEN}Processing: $input_file${NC}"
    echo -e "Output will be: $output_file"
    
    # Convert to TIFF based on file type
    tiff_file="$temp_dir/temp.tif"
    
    case "${ext}" in
        pdf)
            echo "Converting PDF to TIFF..."
            gs -sDEVICE=tiff32nc -r"$dpi" -o "$tiff_file" "$input_file" >/dev/null 2>&1

            if [ ! -f "$tiff_file" ]; then
                echo -e "${RED}Error: Failed to convert PDF${NC}"
                exit 1
            fi
            ;;
        jpg|jpeg|png|tiff|tif|bmp|gif|webp)
            echo "Converting image to TIFF..."
            # Try ImageMagick v7 first, then v6
            if command -v magick >/dev/null 2>&1; then
                magick "$input_file" -density "$dpi" "$tiff_file" >/dev/null 2>&1
            else
                convert "$input_file" -density "$dpi" "$tiff_file" >/dev/null 2>&1
            fi

            if [ ! -f "$tiff_file" ]; then
                echo -e "${RED}Error: Failed to convert image${NC}"
                exit 1
            fi
            ;;
        *)
            echo -e "${RED}Error: Unsupported file format: .${ext}${NC}"
            echo "Supported formats: PDF, JPEG, JPG, PNG, TIFF, TIF, BMP, GIF, WEBP"
            exit 1
            ;;
    esac

    # Run OCR
    echo "Running OCR with language: $language..."
    tesseract "$tiff_file" "$temp_dir/output" -l "$language" pdf >/dev/null 2>&1 || true

    if [ ! -f "$temp_dir/output.pdf" ]; then
        echo -e "${RED}Error: OCR failed${NC}"
        echo "Make sure language pack is installed: tesseract-lang-$language"
        exit 1
    fi
    
    # Move output to final location
    mv "$temp_dir/output.pdf" "$output_file"
    
    # Show file size comparison
    input_size=$(ls -lh "$input_file" | awk '{print $5}')
    output_size=$(ls -lh "$output_file" | awk '{print $5}')
    
    echo -e "${GREEN}✓ Success!${NC}"
    echo "Input:  $input_file ($input_size)"
    echo "Output: $output_file ($output_size)"
    
    if [ "$keep_temp" = true ]; then
        echo -e "${YELLOW}Temp files kept in: $temp_dir${NC}"
    fi
}

# Check dependencies first
check_deps

# Run main function
main "$@"
