# Quick Start Guide

## Prerequisites
- Docker Desktop running
- Node.js and npm installed
- Database container running

## Start the Application

### 1. Start Database (if not already running)
```bash
docker-compose up -d
```

### 2. Start Backend Server
Open a terminal and run:
```bash
cd backend
npm install  # Only needed first time
npm run build
npm start
```
Backend will run on: **http://localhost:3010**

### 3. Start Frontend Server
Open a **new terminal window** and run:
```bash
cd frontend
npm install  # Only needed first time
npm start
```
Frontend will run on: **http://localhost:3000**

## Verify Everything is Running

1. **Database**: Check with `docker ps` - should see `ai4devs-db-2509-sr-db-1`
2. **Backend**: Visit http://localhost:3010/api/candidates (should return JSON or error page)
3. **Frontend**: Visit http://localhost:3000 (should show React app)

## Troubleshooting

### Frontend "Missing script: start" error
- Make sure you're in the `frontend` directory: `cd frontend`
- Check that `package.json` exists: `ls package.json`
- Install dependencies: `npm install`

### Backend connection errors
- Verify database is running: `docker ps`
- Check `.env` file in `backend/` directory has `DATABASE_URL`
- Verify Prisma Client is generated: `cd backend && npx prisma generate`

### Port already in use
- Backend (3010): Check if another process is using it: `lsof -i :3010`
- Frontend (3000): React will automatically use 3001 if 3000 is taken

## Stop Services

- **Frontend**: Press `Ctrl+C` in the frontend terminal
- **Backend**: Press `Ctrl+C` in the backend terminal  
- **Database**: `docker-compose down`

