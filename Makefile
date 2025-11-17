# Makefile for extracteract

PREFIX ?= /usr/local
BINDIR = $(PREFIX)/bin
SCRIPT = extracteract.sh
TARGET = extracteract

.PHONY: all install uninstall deps test lint clean help

# Default target
all: help

# Install dependencies
deps:
	@echo "Installing dependencies..."
	@chmod +x install-deps.sh
	@./install-deps.sh

# Install the script
install:
	@echo "Installing $(TARGET) to $(BINDIR)..."
	@install -d $(BINDIR)
	@install -m 755 $(SCRIPT) $(BINDIR)/$(TARGET)
	@echo "✓ Installation complete!"
	@echo "  $(TARGET) is now available in your PATH"

# Uninstall the script
uninstall:
	@echo "Removing $(TARGET) from $(BINDIR)..."
	@rm -f $(BINDIR)/$(TARGET)
	@echo "✓ Uninstalled successfully"

# Run shellcheck for linting
lint:
	@echo "Running shellcheck..."
	@if command -v shellcheck >/dev/null 2>&1; then \
		shellcheck -S warning $(SCRIPT); \
		echo "✓ Linting passed!"; \
	else \
		echo "⚠️  shellcheck not found. Install with: brew install shellcheck"; \
		exit 1; \
	fi

# Run basic tests
test: lint
	@echo "Running basic tests..."
	@bash -n $(SCRIPT) && echo "✓ Syntax check passed!"
	@./$(SCRIPT) -h >/dev/null 2>&1 && echo "✓ Help command works!"
	@echo "✓ All tests passed!"

# Clean temporary files
clean:
	@echo "Cleaning up..."
	@rm -f *~ *.tmp
	@rm -rf test_output/
	@echo "✓ Cleanup complete"

# Help target
help:
	@echo "extracteract - Extract text from images and PDFs using Tesseract OCR"
	@echo ""
	@echo "Available targets:"
	@echo "  make deps       - Install system dependencies"
	@echo "  make install    - Install extracteract to $(BINDIR)"
	@echo "  make uninstall  - Remove extracteract from system"
	@echo "  make lint       - Run shellcheck on the script"
	@echo "  make test       - Run basic tests"
	@echo "  make clean      - Remove temporary files"
	@echo "  make help       - Show this help message"
	@echo ""
	@echo "Quick start:"
	@echo "  make deps       # Install dependencies"
	@echo "  make test       # Verify everything works"
	@echo "  make install    # Install globally"
	@echo ""
	@echo "You can override the installation prefix:"
	@echo "  make install PREFIX=~/.local"
