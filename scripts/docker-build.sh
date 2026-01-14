#!/bin/bash
echo "🛠️ Building Backend Docker Image..."
docker build -t muchtodo-backend:latest .
echo "✅ Build complete."
