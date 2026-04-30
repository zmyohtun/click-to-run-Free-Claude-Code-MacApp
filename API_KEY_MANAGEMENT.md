# 🔑 NVIDIA NIM API Key Management

## ⚠️ Important: 30-Day Key Rotation

**NVIDIA NIM API keys expire every 30 days!** You must update your key regularly to maintain service.

## 🚀 Quick Update

### Update Your API Key (Recommended Method)

```bash
./update_api_key.sh
```

This script will:
- Show your current key (masked)
- Prompt for your new key
- Backup your current configuration
- Update the `.env` file
- Restart the proxy automatically

### Manual Update

1. Get your new key from [NVIDIA API Keys](https://build.nvidia.com/settings/api-keys)
2. Edit your `.env` file:
   ```bash
   nano .env
   ```
3. Find and replace the `NVIDIA_NIM_API_KEY` line:
   ```dotenv
   NVIDIA_NIM_API_KEY="nvapi-your-new-key-here"
   ```
4. Save and exit (Ctrl+X, then Y, then Enter)
5. Restart the proxy:
   ```bash
   pkill -f "uvicorn server:app"
   # Then start it again or use the Mac app
   ```

## 🔍 Check Your Key Status

```bash
./check_api_key.sh
```

This will:
- Show your current key (masked)
- Test if the key is valid
- Check API connectivity
- Show available models
- Provide update instructions if needed

## 📅 Key Rotation Schedule

### Recommended Schedule

- **Every 25 days**: Check your key status
- **Every 30 days**: Update your key before expiration
- **When errors occur**: Update immediately

### Setting Reminders

#### macOS Calendar Reminder
```bash
# Add a recurring event to your calendar
# Title: "Update NVIDIA NIM API Key"
# Repeat: Every 30 days
# Reminder: 2 days before
```

#### Terminal Reminder (One-time)
```bash
# Add to your shell profile (~/.zshrc or ~/.bashrc)
echo "alias check-nvidia-key='cd ~/free-claude-code && ./check_api_key.sh'" >> ~/.zshrc
```

## 🛠️ Troubleshooting

### Key Not Working

**Symptoms:**
- Proxy fails to start
- API returns 401 errors
- "Invalid API key" messages

**Solutions:**
1. Check key status: `./check_api_key.sh`
2. Update key: `./update_api_key.sh`
3. Verify key format: Should start with `nvapi-`
4. Get new key: https://build.nvidia.com/settings/api-keys

### Key Expired

**Symptoms:**
- Previously working key suddenly fails
- 401 Unauthorized errors
- "API key expired" messages

**Solutions:**
1. Get new key from NVIDIA
2. Update immediately: `./update_api_key.sh`
3. Restart proxy

### Proxy Issues After Key Update

**Symptoms:**
- Updated key but proxy still fails
- Old key still being used

**Solutions:**
1. Stop proxy: `pkill -f "uvicorn server:app"`
2. Verify `.env` file has new key
3. Start proxy again or use Mac app

## 📝 Getting a New API Key

1. Visit [NVIDIA API Keys](https://build.nvidia.com/settings/api-keys)
2. Sign in to your NVIDIA account
3. Click "Generate API Key"
4. Copy the key (starts with `nvapi-`)
5. Update using: `./update_api_key.sh`

## 🔐 Security Best Practices

- **Never share** your API key publicly
- **Don't commit** `.env` file to version control
- **Rotate regularly** (every 30 days)
- **Monitor usage** in NVIDIA dashboard
- **Revoke compromised** keys immediately

## 📊 Key Usage Monitoring

Monitor your API usage at:
- [NVIDIA Build Dashboard](https://build.nvidia.com/)
- Check rate limits and quotas
- Review model usage patterns

## 🔄 Automated Key Rotation (Advanced)

### Create a Rotation Script

```bash
#!/bin/bash
# rotate_nvidia_key.sh

# Check if key is expiring soon
cd ~/free-claude-code
./check_api_key.sh

# If issues found, prompt for update
if [ $? -ne 0 ]; then
    echo "⚠️  API key issues detected"
    ./update_api_key.sh
fi
```

### Schedule with Cron (macOS)

```bash
# Edit crontab
crontab -e

# Add this line to check every week
0 9 * * 1 cd ~/free-claude-code && ./check_api_key.sh >> ~/nvidia_key_check.log 2>&1
```

## 📞 Support

If you encounter issues:

1. **Check key status**: `./check_api_key.sh`
2. **Update key**: `./update_api_key.sh`
3. **View logs**: `tail -f /tmp/fcc-proxy.log`
4. **NVIDIA Support**: https://developer.nvidia.com/

## 🎯 Quick Reference

| Task | Command |
|------|---------|
| Update key | `./update_api_key.sh` |
| Check status | `./check_api_key.sh` |
| Get new key | Visit https://build.nvidia.com/settings/api-keys |
| Restart proxy | `pkill -f "uvicorn server:app"` |
| View logs | `tail -f /tmp/fcc-proxy.log` |

## ⚡ Pro Tips

1. **Set calendar reminders** for key rotation
2. **Keep backup** of working keys (securely)
3. **Test new keys** before old ones expire
4. **Monitor usage** to avoid hitting limits
5. **Update immediately** when you see errors

---

**Remember**: Your NVIDIA NIM API key is your gateway to free AI models. Keep it secure and rotate it regularly!