# How to Start the Application

## ⚠️ Important: Read This First

**The backend is already running!** You don't need to start it again. The error you're seeing happens when you try to start the backend while it's already running.

## Current Status

- ✅ **Backend**: Already running on http://localhost:3010
- ❌ **Frontend**: Not running (you need to start this)
- ✅ **Database**: Running in Docker

## Quick Start

### Start Frontend (Only This is Needed)

Open a **new terminal window** and run:

```bash
cd frontend
npm start
```

The frontend will automatically open at http://localhost:3000

## If You Need to Restart Backend

If you made changes to the backend code and need to restart it:

### Step 1: Stop the existing backend
```bash
# Find and kill the process
lsof -ti:3010 | xargs kill

# Or use pkill
pkill -f "node dist/index.js"
```

### Step 2: Rebuild (if you changed code)
```bash
cd backend
npm run build
```

### Step 3: Start backend
```bash
npm start
```

## Check Service Status

Run this command anytime to see what's running:

```bash
./check-services.sh
```

## Common Errors

### "Error: listen EADDRINUSE: address already in use :::3010"
**Solution**: The backend is already running. You don't need to start it again. Just start the frontend.

### "cd: no such file or directory: frontend"
**Solution**: Make sure you're in the project root directory, then `cd frontend`

### "Missing script: start"
**Solution**: Make sure you're in the correct directory:
- For frontend: `cd frontend` then `npm start`
- For backend: `cd backend` then `npm start`

## Summary

**Right now, you only need to:**
1. Open a new terminal
2. Run: `cd frontend && npm start`
3. Wait for it to open in your browser

That's it! The backend is already running.

