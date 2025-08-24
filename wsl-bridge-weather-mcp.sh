#! /usr/bin/env bash

# Add logging to help debug connection issues
echo "WSL Bridge: Starting weather MCP server connection..." >&2
echo "WSL Bridge: Attempting to connect to container 'weather-mcp'..." >&2

# Check if container exists and is running
if ! docker ps --format "table {{.Names}}" | grep -q "^weather-mcp$"; then
    echo "WSL Bridge: ERROR - Container 'weather-mcp' is not running!" >&2
    echo "WSL Bridge: Available containers:" >&2
    docker ps --format "table {{.Names}}\t{{.Status}}" >&2
    exit 1
fi

echo "WSL Bridge: Container found, executing weather.py..." >&2
exec docker exec -i weather-mcp uv run weather.py
