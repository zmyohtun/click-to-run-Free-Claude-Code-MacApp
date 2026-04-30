# 🎉 Claude Code Mac App - Quick Start

## ✅ Setup Complete!

Your Claude Code Mac app is ready to use!

## 🚀 Launch Options

### Option 1: Double-Click (Easiest)
```bash
open ClaudeCode.app
```

### Option 2: Install to Applications
```bash
./install_app.sh
```
Then launch from Applications folder or Spotlight search.

### Option 3: Command Line
```bash
cd /Users/dr.zinmyotun/free-claude-code
./ClaudeCode.app/Contents/MacOS/claude-code-launcher
```

## 🎯 What Happens When You Launch

1. **Proxy Check**: Verifies if proxy is running on port 8082
2. **Auto-Start**: Launches proxy if not already running
3. **Terminal Opens**: New Terminal window with Claude Code
4. **Ready to Code**: Start using Claude Code immediately!

## 🔧 Current Configuration

- **Proxy**: `http://localhost:8082`
- **Auth**: `freecc`
- **Model**: `nvidia_nim/z-ai/glm4.7`
- **Provider**: NVIDIA NIM

## 📝 First Time Tips

1. **Test the connection**: The app will show connection status in the Terminal
2. **Check the proxy**: Visit `http://localhost:8082/v1/models` to see available models
3. **Customize models**: Edit `.env` file to change models or providers
4. **View logs**: Check `/tmp/fcc-proxy.log` for proxy activity
5. **⚠️ API Key Management**: NVIDIA NIM keys expire every 30 days!

## 🔑 API Key Management (Important!)

### ⚠️ Critical: 30-Day Key Rotation

**Your NVIDIA NIM API key expires every 30 days!** You must update it regularly.

### Quick Commands

```bash
# Check your API key status
./check_api_key.sh

# Update your API key (recommended)
./update_api_key.sh

# Get a new key
# Visit: https://build.nvidia.com/settings/api-keys
```

### When to Update Your Key

- **Every 25-30 days**: Proactively update before expiration
- **When errors occur**: If you see 401 or "invalid key" errors
- **First time setup**: Add your key to `.env` file

### Update Process

1. Get new key from [NVIDIA API Keys](https://build.nvidia.com/settings/api-keys)
2. Run: `./update_api_key.sh`
3. Follow the prompts
4. Restart the app

### Detailed Guide

See `API_KEY_MANAGEMENT.md` for complete API key management instructions including:
- Automated rotation scripts
- Calendar reminders
- Troubleshooting
- Security best practices

## 🎨 App Features

- ✅ One-click launch
- ✅ Automatic proxy management
- ✅ Custom app icon
- ✅ Opens in new Terminal window
- ✅ Background proxy operation
- ✅ Status messages

## 🛠️ Troubleshooting

### API Key Issues

**Symptoms:**
- 401 Unauthorized errors
- "Invalid API key" messages
- Proxy fails to start
- Suddenly stops working

**Solutions:**
```bash
# Check key status
./check_api_key.sh

# Update key
./update_api_key.sh

# Get new key
# Visit: https://build.nvidia.com/settings/api-keys
```

**Note:** Keys expire every 30 days. See `API_KEY_MANAGEMENT.md` for details.

### App won't launch
```bash
# Check dependencies
cd /Users/dr.zinmyotun/free-claude-code
uv sync

# Test proxy manually
uv run uvicorn server:app --host 0.0.0.0 --port 8082
```

### Proxy issues
```bash
# Check if proxy is running
lsof -i :8082

# View proxy logs
tail -f /tmp/fcc-proxy.log

# Restart proxy
pkill -f "uvicorn server:app"
```

### Claude Code connection issues
```bash
# Test proxy API
curl http://localhost:8082/v1/models

# Manual launch with debug
ANTHROPIC_AUTH_TOKEN="freecc" ANTHROPIC_BASE_URL="http://localhost:8082" claude
```

## 📚 Documentation

- **Full README**: See `ClaudeCode.app/README.md`
- **Project README**: See `README.md` in project root
- **Configuration**: Edit `.env` file

## 🎉 You're All Set!

Just double-click `ClaudeCode.app` and start coding with Claude!

---

**Need Help?**
- Check the logs: `/tmp/fcc-proxy.log`
- Verify configuration: `.env` file
- Test proxy: `curl http://localhost:8082/v1/models`