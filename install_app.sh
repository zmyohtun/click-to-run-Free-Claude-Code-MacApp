#!/bin/bash

# Claude Code Mac App Installer

echo "🚀 Claude Code Mac App Installer"
echo "=================================="
echo ""

# Check if app exists
if [ ! -d "ClaudeCode.app" ]; then
    echo "❌ Error: ClaudeCode.app not found in current directory"
    echo "Please run this script from the free-claude-code directory"
    exit 1
fi

# Ask user if they want to install to Applications
echo "This will install ClaudeCode.app to your Applications folder."
echo "Current location: $(pwd)/ClaudeCode.app"
echo ""
read -p "Continue? (y/n) " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Installation cancelled"
    exit 0
fi

# Copy to Applications folder
echo "📦 Copying to Applications folder..."
cp -R ClaudeCode.app /Applications/

# Check if copy was successful
if [ $? -eq 0 ]; then
    echo "✅ Installation successful!"
    echo ""
    echo "You can now launch Claude Code from:"
    echo "  - Applications folder"
    echo "  - Spotlight search (Cmd+Space, type 'Claude Code')"
    echo "  - Launchpad"
    echo ""
    echo "Or double-click: /Applications/ClaudeCode.app"
else
    echo "❌ Installation failed"
    echo "You may need to run with sudo:"
    echo "  sudo ./install_app.sh"
    exit 1
fi