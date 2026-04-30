#!/bin/bash

# NVIDIA NIM API Key Updater for Free Claude Code

echo "🔑 NVIDIA NIM API Key Updater"
echo "=============================="
echo ""

# Get the project directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
ENV_FILE="$SCRIPT_DIR/.env"

# Check if .env file exists
if [ ! -f "$ENV_FILE" ]; then
    echo "❌ Error: .env file not found at $ENV_FILE"
    exit 1
fi

# Show current key (masked)
CURRENT_KEY=$(grep "NVIDIA_NIM_API_KEY" "$ENV_FILE" | cut -d'"' -f2)
if [ -n "$CURRENT_KEY" ]; then
    KEY_LENGTH=${#CURRENT_KEY}
    MASKED_KEY="${CURRENT_KEY:0:8}...${CURRENT_KEY: -8}"
    echo "📋 Current API Key: $MASKED_KEY"
    echo "   Length: $KEY_LENGTH characters"
    echo ""
else
    echo "⚠️  No current API key found"
    echo ""
fi

# Prompt for new key
echo "🔑 Enter your new NVIDIA NIM API Key:"
echo "   Get your key at: https://build.nvidia.com/settings/api-keys"
echo ""
read -p "New API Key: " NEW_KEY

# Validate key format
if [[ ! "$NEW_KEY" =~ ^nvapi- ]]; then
    echo "⚠️  Warning: Key doesn't start with 'nvapi-'"
    echo "   NVIDIA NIM keys typically start with 'nvapi-'"
    echo ""
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "❌ Update cancelled"
        exit 0
    fi
fi

# Backup current .env file
BACKUP_FILE="$ENV_FILE.backup.$(date +%Y%m%d_%H%M%S)"
cp "$ENV_FILE" "$BACKUP_FILE"
echo "💾 Backup created: $BACKUP_FILE"

# Update the API key in .env file
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    sed -i '' "s/NVIDIA_NIM_API_KEY=\"[^\"]*\"/NVIDIA_NIM_API_KEY=\"$NEW_KEY\"/" "$ENV_FILE"
else
    # Linux
    sed -i "s/NVIDIA_NIM_API_KEY=\"[^\"]*\"/NVIDIA_NIM_API_KEY=\"$NEW_KEY\"/" "$ENV_FILE"
fi

# Verify the update
UPDATED_KEY=$(grep "NVIDIA_NIM_API_KEY" "$ENV_FILE" | cut -d'"' -f2)
if [ "$UPDATED_KEY" == "$NEW_KEY" ]; then
    echo "✅ API Key updated successfully!"
    echo ""
    echo "📋 New API Key: ${NEW_KEY:0:8}...${NEW_KEY: -8}"
    echo ""
    echo "🔄 Restarting proxy..."
    pkill -f "uvicorn server:app" 2>/dev/null
    sleep 2
    echo "✅ Proxy stopped"
    echo ""
    echo "🚀 You can now restart the proxy or use the Mac app"
    echo "   The new key will be used automatically"
else
    echo "❌ Failed to update API key"
    echo "   Restoring from backup..."
    cp "$BACKUP_FILE" "$ENV_FILE"
    exit 1
fi