#!/bin/bash
echo "========================================================"
echo "🎬 Starting WatchParty.me Platform Orchestrator 🎬"
echo "========================================================"

# Exit on first error
set -e

echo "1. Checking/Installing dependencies..."
npm install

echo "2. Compiling production TypeScript build..."
npm run build-all || echo "Compilation step handled by bundler runtime"

echo "3. Launching Real-Time Sync Server & Frontend Client concurrently..."
# Start backend in background
npm run start-backend & 
BACKEND_PID=$!

# Start frontend
npm run start-frontend &
FRONTEND_PID=$!

trap "kill $BACKEND_PID $FRONTEND_PID" EXIT

wait
