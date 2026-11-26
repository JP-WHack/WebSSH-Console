#!/bin/bash

echo "======================================"
echo "  Web SSH Server with localhost.run"
echo "======================================"
echo ""


if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install
    echo ""
fi


PORT=${PORT:-3002}

echo "🚀 Starting Web SSH Server on port $PORT..."
echo ""


node server.js &
SERVER_PID=$!


sleep 2

echo ""
echo "✅ Server started (PID: $SERVER_PID)"
echo "📍 Local: http://localhost:$PORT"
echo ""
echo "🌐 Starting localhost.run tunnel..."
echo ""


ssh -R 80:localhost:$PORT nokey@localhost.run


echo ""
echo "🛑 Stopping server..."
kill $SERVER_PID 2>/dev/null
echo "👋 Goodbye!"
