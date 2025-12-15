#!/bin/bash

echo "🚀 Task Management API Setup"
echo "=============================="
echo ""

# Check if .env exists
if [ ! -f .env ]; then
    echo "📝 Creating .env file from .env.example..."
    cp .env.example .env
    echo "✅ .env file created"
    echo "⚠️  Please update JWT_SECRET in .env for production use"
else
    echo "✅ .env file already exists"
fi

echo ""
echo "🐳 Starting Docker containers..."
docker compose up --build -d

echo ""
echo "⏳ Waiting for services to be ready..."
sleep 10

echo ""
echo "🎉 Setup complete!"
echo ""
echo "📊 Service Status:"
docker compose ps
echo ""
echo "🔗 API Endpoints:"
echo "   Health Check: http://localhost:5000/health"
echo "   API Base URL: http://localhost:5000/api"
echo ""
echo "📚 Available Routes:"
echo "   POST   /api/auth/register"
echo "   POST   /api/auth/login"
echo "   GET    /api/auth/profile"
echo "   GET    /api/projects"
echo "   POST   /api/projects"
echo "   GET    /api/tasks"
echo "   POST   /api/tasks"
echo ""
echo "📝 View logs: docker compose logs -f app"
echo "🛑 Stop services: docker compose down"
