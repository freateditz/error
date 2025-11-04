#!/bin/bash

echo "============================================"
echo "Starting Chat Application"
echo "============================================"

# Check if .env files exist
if [ ! -f "/app/backend/.env" ]; then
    echo "⚠️  Warning: /app/backend/.env not found"
    echo "   Please create it with required environment variables"
fi

if [ ! -f "/app/frontend/.env" ]; then
    echo "⚠️  Warning: /app/frontend/.env not found"
    echo "   Please create it with required environment variables"
fi

# Check if node_modules exist
if [ ! -d "/app/node_modules" ]; then
    echo "📦 Installing root dependencies..."
    cd /app && npm install --legacy-peer-deps
fi

if [ ! -d "/app/frontend/node_modules" ]; then
    echo "📦 Installing frontend dependencies..."
    cd /app/frontend && npm install
fi

# Start MongoDB if not running
if ! pgrep -x "mongod" > /dev/null; then
    echo "🍃 Starting MongoDB..."
    sudo service mongodb start || sudo systemctl start mongodb || mongod --fork --logpath /var/log/mongodb.log
fi

# Start Redis if not running  
if ! pgrep -x "redis-server" > /dev/null; then
    echo "🔴 Starting Redis..."
    sudo service redis-server start || sudo systemctl start redis || redis-server --daemonize yes
fi

# Reload supervisor configuration
echo "🔄 Reloading supervisor configuration..."
sudo supervisorctl reread
sudo supervisorctl update

# Start all services
echo "🚀 Starting all services..."
sudo supervisorctl start app:*

echo ""
echo "============================================"
echo "Application Status:"
echo "============================================"
sudo supervisorctl status

echo ""
echo "============================================"
echo "Access URLs:"
echo "============================================"
echo "  Frontend:        http://localhost:3000"
echo "  Backend Chat:    http://localhost:8001/chat-api"
echo "  Backend Tools:   http://localhost:8002/tools"
echo "  Chat API Docs:   http://localhost:8001/chat/v1/docs"
echo "  Tools API Docs:  http://localhost:8002/tools/v1/docs"
echo "============================================"
echo ""
echo "To view logs:"
echo "  Backend Chat:  tail -f /var/log/supervisor/backend-chat.log"
echo "  Backend Tools: tail -f /var/log/supervisor/backend-tools.log"
echo "  Frontend:      tail -f /var/log/supervisor/frontend.log"
echo ""
echo "To restart services:"
echo "  sudo supervisorctl restart app:*"
echo "============================================"
