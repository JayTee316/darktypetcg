#!/bin/bash
echo "========================================"
echo "  Dark Type TCG - Starting local server"
echo "========================================"
echo ""

# Try Python 3 first
if command -v python3 &> /dev/null; then
    echo "Starting with Python 3..."
    echo "Opening: http://localhost:8080"
    # Open browser after 1 second
    (sleep 1 && open "http://localhost:8080" 2>/dev/null || xdg-open "http://localhost:8080" 2>/dev/null) &
    python3 -m http.server 8080
    exit 0
fi

# Try Python 2
if command -v python &> /dev/null; then
    echo "Starting with Python 2..."
    echo "Opening: http://localhost:8080"
    (sleep 1 && open "http://localhost:8080" 2>/dev/null || xdg-open "http://localhost:8080" 2>/dev/null) &
    python -m SimpleHTTPServer 8080
    exit 0
fi

# Try Node/npx
if command -v npx &> /dev/null; then
    echo "Starting with Node.js..."
    echo "Opening: http://localhost:3000"
    (sleep 2 && open "http://localhost:3000" 2>/dev/null || xdg-open "http://localhost:3000" 2>/dev/null) &
    npx serve . -l 3000
    exit 0
fi

echo "ERROR: Python or Node.js not found."
echo "Install Python from https://www.python.org/downloads/"
echo "Then run: python3 -m http.server 8080"
