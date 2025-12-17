#!/bin/bash
set -e

echo "--- Starting containers with docker compose ---"

# Start the services defined in docker-compose.yml in detached mode (-d)
# The --build flag ensures the latest image is used (optional but safe)
docker compose -f ../docker-compose.yml up -d 

if [ $? -eq 0 ]; then
  echo "✅ Application started. Check status with: docker compose -f ../docker-compose.yml ps"
  echo "Access the application health check at: http://localhost:3000/health"
else
  echo "❌ Docker compose failed to start containers."
  exit 1
fi