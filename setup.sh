; Simple startup script for macOS/Linux development
#!/bin/bash

# Axiom Kernel Development Setup
# This script initializes the development environment

set -e

echo "🚀 Axiom Kernel - Development Setup"
echo "===================================="
echo ""

# Check if make is available
if ! command -v make &> /dev/null; then
    echo "❌ Error: make is not installed"
    exit 1
fi

# Check if nasm is available
if ! command -v nasm &> /dev/null; then
    echo "⚠️  Warning: NASM is not installed"
    echo "   Install with: brew install nasm"
fi

# Check if qemu is available (optional)
if ! command -v qemu-system-x86_64 &> /dev/null; then
    echo "ℹ️  Note: QEMU not found (optional for testing)"
    echo "   Install with: brew install qemu"
fi

# Create project structure
echo "📁 Initializing project structure..."
make init 2>/dev/null || {
    mkdir -p build boot kernel lib drivers tests docs
    echo "✓ Directories created"
}

echo ""
echo "✓ Setup complete!"
echo ""
echo "Quick start:"
echo "  make build        - Build the kernel"
echo "  make run          - Run in QEMU"
echo "  make debug        - Debug with GDB"
echo "  make help         - Show all available commands"
echo ""
echo "Happy hacking! 🎉"
