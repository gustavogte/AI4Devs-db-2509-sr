#!/bin/bash
# Script to stop the frontend application
# Usage: ./stop-frontend.sh

echo "Stopping frontend application..."

# Find and kill process on port 3000
if lsof -ti:3000 > /dev/null 2>&1; then
    PID=$(lsof -ti:3000)
    echo "Found frontend process on port 3000 (PID: $PID)"
    kill $PID
    sleep 1
    
    # Check if it's still running
    if lsof -ti:3000 > /dev/null 2>&1; then
        echo "Process still running, forcing kill..."
        kill -9 $PID
    fi
    
    echo "✅ Frontend stopped"
else
    echo "No process found on port 3000"
fi

# Also kill any react-scripts processes
REACT_PIDS=$(ps aux | grep "react-scripts" | grep -v grep | awk '{print $2}')
if [ ! -z "$REACT_PIDS" ]; then
    echo "Killing react-scripts processes: $REACT_PIDS"
    echo $REACT_PIDS | xargs kill 2>/dev/null
fi

echo "Done."

