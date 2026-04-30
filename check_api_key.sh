#!/bin/bash

# NVIDIA NIM API Key Expiration Checker

echo "🔍 NVIDIA NIM API Key Status"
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

# Get the API key
API_KEY=$(grep "NVIDIA_NIM_API_KEY" "$ENV_FILE" | cut -d'"' -f2)

if [ -z "$API_KEY" ]; then
    echo "❌ No NVIDIA NIM API key found in .env file"
    echo ""
    echo "🔑 To add an API key, run:"
    echo "   ./update_api_key.sh"
    exit 1
fi

# Show key info
KEY_LENGTH=${#API_KEY}
MASKED_KEY="${API_KEY:0:8}...${API_KEY: -8}"
echo "📋 API Key: $MASKED_KEY"
echo "   Length: $KEY_LENGTH characters"
echo ""

# Check if key format is valid
if [[ ! "$API_KEY" =~ ^nvapi- ]]; then
    echo "⚠️  Warning: Key doesn't start with 'nvapi-'"
    echo "   This might not be a valid NVIDIA NIM API key"
    echo ""
fi

# Test with NVIDIA NIM API
echo "🔗 Testing API key validity..."
echo ""

# Make the API request and capture both response and HTTP code
TEMP_FILE=$(mktemp)
HTTP_CODE=$(curl -s -w "%{http_code}" \
    -H "Authorization: Bearer $API_KEY" \
    -H "Content-Type: application/json" \
    -o "$TEMP_FILE" \
    --connect-timeout 10 \
    --max-time 30 \
    "https://integrate.api.nvidia.com/v1/models" 2>/dev/null)

RESPONSE_BODY=$(cat "$TEMP_FILE" 2>/dev/null)
rm -f "$TEMP_FILE"

# Check if we got a valid response
if [ -z "$HTTP_CODE" ] || [ "$HTTP_CODE" == "000" ]; then
    echo "⚠️  Unable to connect to NVIDIA NIM API"
    echo "   This could be due to network issues or API being temporarily unavailable"
    echo ""
    echo "📋 Your API key configuration:"
    echo "   Key: $MASKED_KEY"
    echo "   Length: $KEY_LENGTH characters"
    if [[ "$API_KEY" =~ ^nvapi- ]]; then
        echo "   Format: ✅ Valid (starts with nvapi-)"
    else
        echo "   Format: ⚠️  May be invalid (should start with nvapi-)"
    fi
    echo ""
    echo "💡 If you're experiencing issues, try updating your key:"
    echo "   ./update_api_key.sh"
    echo ""
    echo "🔗 Get your API key at: https://build.nvidia.com/settings/api-keys"
    exit 0
fi

if [ "$HTTP_CODE" == "200" ]; then
    echo "✅ API Key is valid and working!"
    echo ""
    echo "📊 Available models:"
    echo "$RESPONSE_BODY" | grep -o '"id":"[^"]*"' | head -5 | sed 's/"id":"//g' | sed 's/"//g' | sed 's/^/   - /'
    echo "   ... and more"
    echo ""
    echo "💡 Note: NVIDIA NIM API keys expire every 30 days"
    echo "   If you experience issues, update your key with:"
    echo "   ./update_api_key.sh"
elif [ "$HTTP_CODE" == "401" ]; then
    echo "❌ API Key is invalid or expired"
    echo ""
    echo "🔑 Please update your API key:"
    echo "   ./update_api_key.sh"
    echo ""
    echo "📝 Get a new key at: https://build.nvidia.com/settings/api-keys"
else
    echo "⚠️  Unable to verify API key status (HTTP $HTTP_CODE)"
    echo ""
    echo "📝 Response: $RESPONSE_BODY"
    echo ""
    echo "💡 If you're experiencing issues, try updating your key:"
    echo "   ./update_api_key.sh"
fi

echo ""
echo "🔗 Get your API key at: https://build.nvidia.com/settings/api-keys"