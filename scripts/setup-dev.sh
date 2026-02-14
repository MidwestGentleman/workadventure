#!/bin/bash
set -e

echo "🚀 WorkAdventure (Maestro Fork) - Local Development Setup"
echo ""

# Check prerequisites
echo "Checking prerequisites..."

if ! command -v docker &> /dev/null; then
    echo "❌ Docker not found. Please install Docker: https://docs.docker.com/get-docker/"
    exit 1
fi

if ! command -v docker compose &> /dev/null; then
    echo "❌ Docker Compose not found. Please install Docker Compose v2+."
    exit 1
fi

if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found. Please install Node.js 22+: https://nodejs.org/"
    exit 1
fi

DOCKER_VERSION=$(docker --version | grep -oP '\d+\.\d+\.\d+' | head -1)
NODE_VERSION=$(node --version | grep -oP '\d+' | head -1)

echo "✅ Docker $DOCKER_VERSION found"
echo "✅ Node.js v$NODE_VERSION found"
echo ""

# Create .env if it doesn't exist
if [ ! -f .env ]; then
    echo "Creating .env from template..."
    cp .env.template .env
    echo "✅ .env created"
else
    echo "✅ .env already exists"
fi

# Check /etc/hosts
echo ""
echo "Checking /etc/hosts configuration..."

REQUIRED_HOST="play.workadventure.localhost"

if grep -q "$REQUIRED_HOST" /etc/hosts 2>/dev/null; then
    echo "✅ /etc/hosts configured"
else
    echo "⚠️  /etc/hosts needs configuration"
    echo ""
    echo "Add this line to /etc/hosts (requires sudo):"
    echo ""
    echo "127.0.0.1 oidc.workadventure.localhost redis.workadventure.localhost play.workadventure.localhost traefik.workadventure.localhost matrix.workadventure.localhost extra.workadventure.localhost icon.workadventure.localhost map-storage.workadventure.localhost uploader.workadventure.localhost maps.workadventure.localhost api.workadventure.localhost front.workadventure.localhost"
    echo ""
    read -p "Add automatically? (requires sudo) [y/N]: " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "127.0.0.1 oidc.workadventure.localhost redis.workadventure.localhost play.workadventure.localhost traefik.workadventure.localhost matrix.workadventure.localhost extra.workadventure.localhost icon.workadventure.localhost map-storage.workadventure.localhost uploader.workadventure.localhost maps.workadventure.localhost api.workadventure.localhost front.workadventure.localhost" | sudo tee -a /etc/hosts
        echo "✅ /etc/hosts updated"
    else
        echo "ℹ️  Skipping /etc/hosts update. You'll need to add it manually."
    fi
fi

echo ""
echo "Setup complete! 🎉"
echo ""
echo "Next steps:"
echo "  1. Start the development environment:"
echo "     $ docker compose up"
echo ""
echo "  2. Wait for all services to start (5-10 minutes on first run)"
echo ""
echo "  3. Access WorkAdventure:"
echo "     - Play: http://play.workadventure.localhost/"
echo "     - Traefik Dashboard: http://traefik.workadventure.localhost/"
echo ""
echo "  4. Test credentials: User1 / pwd"
echo ""
echo "For more information, see CONTRIBUTING.md"
