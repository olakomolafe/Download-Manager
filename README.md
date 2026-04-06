# Ola's Download Manager

A Chrome/Edge extension download manager with a local Node.js server for managing downloads.

## Quick Start

### 1. Install Node.js
Download from https://nodejs.org (LTS version)

### 2. Start the server
```bash
node server/server.js
```
Or double-click `start_server.bat`

Server runs on `http://127.0.0.1:8765`

### 3. Install the extension

1. Open Chrome/Edge and go to `chrome://extensions`
2. Enable **Developer mode** (top-right)
3. Click **Load unpacked**
4. Select the `extension/` folder

## Features

- **Paste URL to download** - Enter any download URL directly in the extension
- **Pause/Resume/Stop** - Control downloads in progress
- **Progress tracking** - See download speed and ETA
- **Auto-start** - Server starts automatically when laptop boots

## Auto-start on Windows

Run once to add to startup:
```bash
cscript add_to_startup.vbs
```

## Download Location

Files are saved to: `~/Downloads/MyDownloader/`

## File Structure

```
download-manager/
├── server/
│   └── server.js        # Node.js download server
├── extension/
│   ├── manifest.json    # Extension manifest (MV3)
│   ├── popup.html       # Extension popup UI
│   ├── popup.js         # Popup logic
│   └── icon*.png       # Extension icons
├── start_server.bat     # Quick start script
└── add_to_startup.vbs  # Auto-start setup
```

## API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/download` | POST | Start download (`{"url": "..."}`) |
| `/pause` | POST | Pause download (`{"id": "..."}`) |
| `/resume` | POST | Resume download (`{"id": "..."}`) |
| `/stop` | POST | Stop download (`{"id": "..."}`) |
| `/progress` | GET | Get all downloads |
| `/health` | GET | Check server status |
