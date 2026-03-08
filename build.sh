#!/bin/bash

echo "================================="
echo "Fast File Copier Build Script"
echo "================================="

# Detect OS
OS="$(uname)"

echo "Detected OS: $OS"

# Create virtual environment
echo "Creating virtual environment..."
python3 -m venv venv

# Activate environment
if [[ "$OS" == "Linux" || "$OS" == "Darwin" ]]; then
    source venv/bin/activate
else
    source venv/Scripts/activate
fi

echo "Installing dependencies..."
pip install -r requirements.txt

echo "Building executable..."
pyinstaller --onefile --windowed --icon=icon.ico fastcopy_ui.py

echo "Build complete!"

echo "Executable available in:"
echo "dist/"