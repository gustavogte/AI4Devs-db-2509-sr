#!/bin/bash
# Script to check if backend and frontend services are running
# Usage: ./check-services.sh

echo "=== Service Status Check ==="
echo ""

# Check Backend (port 3010)
if lsof -ti:3010 > /dev/null 2>&1; then
    BACKEND_PID=$(lsof -ti:3010)
    echo "✅ Backend is RUNNING on http://localhost:3010"
    echo "   PID: $BACKEND_PID"
    if curl -s http://localhost:3010 > /dev/null 2>&1; then
        echo "   Status: Responding to requests"
    else
        echo "   Status: Port in use but not responding"
    fi
else
    echo "❌ Backend is NOT running"
    echo "   Start with: cd backend && npm start"
fi
echo ""

# Check Frontend (port 3000)
if lsof -ti:3000 > /dev/null 2>&1; then
    FRONTEND_PID=$(lsof -ti:3000)
    echo "✅ Frontend is RUNNING on http://localhost:3000"
    echo "   PID: $FRONTEND_PID"
    if curl -s http://localhost:3000 > /dev/null 2>&1; then
        echo "   Status: Responding to requests"
    else
        echo "   Status: Port in use but not responding"
    fi
else
    echo "❌ Frontend is NOT running"
    echo "   Start with: cd frontend && npm start"
fi
echo ""

# Check Database
if docker ps | grep -q "ai4devs-db-2509-sr-db-1"; then
    echo "✅ Database container is RUNNING"
    echo "   Container: ai4devs-db-2509-sr-db-1"
else
    echo "❌ Database container is NOT running"
    echo "   Start with: docker-compose up -d"
fi
echo ""

