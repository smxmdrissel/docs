#!/bin/bash
set -e

echo "Setting up FedRAMP documentation environment..."
echo ""

# Check Python version
echo "Checking Python version..."
if ! command -v python3 &> /dev/null; then
    echo "Error: python3 is not installed"
    exit 1
fi

python_version=$(python3 -c 'import sys; print(".".join(map(str, sys.version_info[:2])))')
required_version="3.10"

# Compare versions
if [ "$(printf '%s\n' "$required_version" "$python_version" | sort -V | head -n1)" != "$required_version" ]; then
    echo "Error: Python $required_version or higher is required (found $python_version)"
    exit 1
fi
echo "✓ Python $python_version found"
echo ""

# Set up Python venv
if [ ! -d ".venv" ]; then
    echo "Creating Python virtual environment..."
    python3 -m venv .venv
    echo "✓ Virtual environment created"
else
    echo "✓ Virtual environment already exists"
fi
echo ""

echo "Activating virtual environment..."
source .venv/bin/activate

echo "Installing Python dependencies..."
pip install -r tools/requirements.txt
echo "✓ Python dependencies installed"
echo ""

# Check if bun is installed
echo "Checking for Bun..."
if ! command -v bun &> /dev/null; then
    echo "Error: Bun is not installed."
    echo ""
    echo "Install Bun by running:"
    echo "  curl -fsSL https://bun.com/install | bash"
    echo ""
    echo "Then restart your terminal and run this script again."
    exit 1
fi

bun_version=$(bun --version)
echo "✓ Bun $bun_version found"
echo ""

echo "Installing Bun dependencies..."
cd tools
bun install
echo "✓ Bun dependencies installed"
echo ""


echo "=========================================="
echo "✓ Setup complete!"
echo "=========================================="
echo ""
echo "To activate the environment in the future, run:"
echo "  source .venv/bin/activate"
echo ""
echo "Available commands:"
echo "  cd tools && bun test        - Run JSON schema validation tests"
echo "  cd tools && bun run build   - Build the static site"
echo "  cd tools && bun run watch   - Watch for changes and rebuild"
echo "  cd tools/site && zensical serve  - Preview the site locally"
echo ""
