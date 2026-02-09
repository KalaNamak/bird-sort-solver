#!/bin/bash

echo "=================================="
echo "🐦 Bird Sort Solver - Quick Setup"
echo "=================================="
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed!"
    echo "Please install Node.js from: https://nodejs.org"
    echo "Then run this script again."
    exit 1
fi

echo "✅ Node.js version: $(node --version)"
echo "✅ npm version: $(npm --version)"
echo ""

# Check if in correct directory
if [ ! -f "package.json" ]; then
    echo "❌ Error: package.json not found!"
    echo "Please run this script from the project root directory."
    exit 1
fi

echo "📦 Installing dependencies..."
echo "This may take 2-3 minutes..."
echo ""

npm install

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Dependencies installed successfully!"
    echo ""
    echo "=================================="
    echo "🎉 Setup Complete!"
    echo "=================================="
    echo ""
    echo "Next steps:"
    echo ""
    echo "1. Test locally:"
    echo "   npm run dev"
    echo "   Then open http://localhost:5173"
    echo ""
    echo "2. Deploy to GitHub Pages:"
    echo "   npm run deploy"
    echo ""
    echo "3. Visit your live site:"
    echo "   https://kalanamak.github.io/MobileBirdSort/"
    echo ""
    echo "📚 For more help, see DEPLOYMENT.md"
    echo ""
else
    echo ""
    echo "❌ Installation failed!"
    echo "Please check the error messages above."
    exit 1
fi
