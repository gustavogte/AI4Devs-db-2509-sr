#!/bin/bash
# Script to start the frontend application
# Usage: ./start-frontend.sh

cd "$(dirname "$0")/frontend" || exit 1

if [ ! -f "package.json" ]; then
    echo "Error: package.json not found in frontend directory"
    exit 1
fi

echo "Starting frontend application..."
echo "Frontend will be available at http://localhost:3000"
echo "Press Ctrl+C to stop"
echo ""

npm start

