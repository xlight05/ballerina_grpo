# CodeBoost Extension Troubleshooting

## Chat View Not Visible

If you can't find the CodeBoost Chat after activation:

### Option 1: Check Explorer Panel
1. Look in the **Explorer** panel (left sidebar)
2. You should see a "**CodeBoost Chat**" section
3. If the Explorer panel is collapsed, click the Explorer icon in the Activity Bar

### Option 2: Use Command Palette
1. Press `Ctrl/Cmd + Shift + P` to open Command Palette
2. Type "**Open CodeBoost Chat**" and press Enter
3. This will show a message directing you to the Explorer panel

### Option 3: Manual Navigation
1. Go to **View** → **Open View**
2. Search for "**CodeBoost Chat**"
3. Select it to make it visible

## Extension Activation Issues

### Check Extension Logs
1. Open **View** → **Output**
2. Select "**CodeBoost Language Server**" from dropdown
3. Look for activation logs starting with `[EXTENSION] [INFO] CodeBoost extension activating`

### Common Issues
- **Language Server not starting**: Check Ollama is running on port 11434
- **Webview not loading**: Check browser console in webview for React errors
- **Communication errors**: Check message flow logs in Output panel

## Development Mode Debugging

### Extension Side
- Logs appear in VS Code Output Panel → "CodeBoost Language Server"
- Use `logger.debug()` for detailed debugging
- Check extension host logs for activation issues

### Webview Side  
- Open webview Developer Tools: `Ctrl/Cmd + Shift + I` while webview is focused
- React errors appear in browser console
- Network tab shows communication with extension

### Build Issues
```bash
# Clean rebuild
npm run clean
npm run build:all

# Check individual builds
npm run build:extension
npm run build:webview
```

## Expected Behavior After Fix

1. **Extension Activation**: Welcome message appears after ~1 second
2. **Chat View**: Visible in Explorer panel automatically
3. **Command Palette**: "Open CodeBoost Chat" works and shows helpful message
4. **Logging**: Detailed logs in Output panel for debugging

## Next Steps for Testing

1. Press `F5` to launch Extension Development Host
2. Extension should activate automatically with welcome message
3. Look for "CodeBoost Chat" in Explorer panel
4. Test sending a message (requires Ollama running)
5. Check logs in Output panel for any issues