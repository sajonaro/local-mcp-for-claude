#! /usr/bin/env bash

echo "Building weather MCP server Docker image..."
docker build -t weather-server .

echo "Stopping any existing weather-mcp container..."
docker stop weather-mcp 2>/dev/null || true
docker rm weather-mcp 2>/dev/null || true

echo "Starting weather-mcp container..."
docker run -d --name weather-mcp -i --restart unless-stopped weather-server

echo "Checking container status..."
docker ps | grep weather-mcp

echo "Weather MCP server container started successfully!"
echo "Container logs can be viewed with: docker logs weather-mcp"
