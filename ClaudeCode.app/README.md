# Claude Code Mac App

This is a macOS application that launches Claude Code with the Free Claude Code proxy.

## Features

- 🚀 One-click launch of Claude Code with proxy
- 🔄 Automatic proxy startup (if not already running)
- 🎨 Custom app icon
- 💻 Opens in new Terminal window

## How to Use

1. **Double-click** `ClaudeCode.app` to launch
2. The app will:
   - Check if the proxy is running on port 8082
   - Start the proxy if needed
   - Open a new Terminal window with Claude Code
3. Start coding!

## Configuration

The app uses the configuration from your `.env` file in the Free Claude Code project directory.

### Default Settings

- **Proxy URL**: `http://localhost:8082`
- **Auth Token**: `freecc`
- **Model**: `nvidia_nim/z-ai/glm4.7` (configurable in `.env`)

## Troubleshooting

### App won't launch

1. Make sure you have the required dependencies:
   ```bash
   cd /Users/dr.zinmyotun/free-claude-code
   uv sync
   ```

2. Check that the proxy isn't already running on a different port:
   ```bash
   lsof -i :8082
   ```

3. Check the proxy log:
   ```bash
   tail -f /tmp/fcc-proxy.log
   ```

### Proxy won't start

1. Check your `.env` file has valid API keys
2. Make sure you're in the correct project directory
3. Try starting the proxy manually:
   ```bash
   cd /Users/dr.zinmyotun/free-claude-code
   uv run uvicorn server:app --host 0.0.0.0 --port 8082
   ```

### Claude Code won't connect

1. Verify the proxy is running:
   ```bash
   curl http://localhost:8082/v1/models
   ```

2. Check your environment variables in the Terminal window

## Manual Launch

If you prefer to launch manually:

```bash
cd /Users/dr.zinmyotun/free-claude-code
ANTHROPIC_AUTH_TOKEN="freecc" ANTHROPIC_BASE_URL="http://localhost:8082" claude
```

## App Structure

```
ClaudeCode.app/
├── Contents/
│   ├── Info.plist          # App metadata
│   ├── MacOS/
│   │   └── claude-code-launcher  # Launch script
│   └── Resources/
│       ├── AppIcon.icns    # App icon
│       └── AppIcon.png     # Icon source
```

## Customization

### Change the Icon

1. Create a new PNG icon (recommended: 1024x1024 pixels)
2. Convert to ICNS format:
   ```bash
   sips -s format icns your-icon.png --out ClaudeCode.app/Contents/Resources/AppIcon.icns
   ```

### Modify Launch Behavior

Edit the launch script:
```bash
open -a TextEdit ClaudeCode.app/Contents/MacOS/claude-code-launcher
```

## System Requirements

- macOS 10.13 or later
- Python 3.14
- Claude Code CLI
- uv package manager

## License

MIT License - See main project LICENSE for details.