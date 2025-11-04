#!/bin/bash

echo "Starting restructure..."

# Create new directory structure
mkdir -p backend/src/chat-api
mkdir -p backend/src/tools-api
mkdir -p backend/src/lib
mkdir -p frontend
mkdir -p shared

# Move backend-chat to backend/src/chat-api
echo "Moving backend-chat..."
cp -r backend-chat/src/* backend/src/chat-api/
cp backend-chat/*.json backend/src/chat-api/ 2>/dev/null || true
cp backend-chat/webpack.config.js backend/src/chat-api/ 2>/dev/null || true

# Move tools-api to backend/src/tools-api
echo "Moving tools-api..."
cp -r tools-api/src/* backend/src/tools-api/
cp tools-api/*.json backend/src/tools-api/ 2>/dev/null || true
cp tools-api/webpack.config.js backend/src/tools-api/ 2>/dev/null || true

# Move lib to backend/src/lib
echo "Moving lib..."
cp -r lib/* backend/src/lib/

# Move frontend-chat to frontend
echo "Moving frontend..."
cp -r frontend-chat/* frontend/

# Copy contracts and scripts to shared
echo "Moving shared resources..."
cp -r contracts shared/ 2>/dev/null || true

echo "Restructure complete!"
