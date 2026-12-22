#!/usr/bin/env bash
set -e

BACKEND_ENV_FILE="./expensy_backend/.env.local"
FRONTEND_ENV_FILE="./expensy_frontend/.env.local"

if [ ! -f "$BACKEND_ENV_FILE" ]; then
    echo "Error: $BACKEND_ENV_FILE not found."
    exit 1
fi

if [ ! -f "$FRONTEND_ENV_FILE" ]; then
    echo "Error: $FRONTEND_ENV_FILE not found."
    exit 1
fi

# Load only backend variables into the shell session (for mongo and redis containers)
set -a
source "$BACKEND_ENV_FILE"
set +a

NETWORK="app-network"

echo "1. Ensuring Docker network '$NETWORK' exists..."
docker network inspect "$NETWORK" >/dev/null 2>&1 || docker network create "$NETWORK"

echo "2. Removing existing containers (if any)..."
docker rm -f frontend backend redis mongo >/dev/null 2>&1 || true

echo "3. Starting MongoDB..."
docker run -d \
  --name mongo \
  --network "$NETWORK" \
  -e MONGO_INITDB_ROOT_USERNAME="$MONGO_INITDB_ROOT_USERNAME" \
  -e MONGO_INITDB_ROOT_PASSWORD="$MONGO_INITDB_ROOT_PASSWORD" \
  -v mongo_data:/data/db \
  -p 27017:27017 \
  mongo:7

echo "4. Starting Redis..."
docker run -d \
  --name redis \
  --network "$NETWORK" \
  -v redis_data:/data \
  -p 6379:6379 \
  redis:7-alpine redis-server --requirepass "$REDIS_PASSWORD"

echo "5. Building and starting Backend..."
docker build -t expensy_backend ./expensy_backend
docker run -d \
  --name backend \
  --network "$NETWORK" \
  --env-file "$BACKEND_ENV_FILE" \
  -p 8706:8706 \
  expensy_backend

echo "6. Building and starting Frontend..."
docker build -t expensy_frontend ./expensy_frontend
docker run -d \
  --name frontend \
  --network "$NETWORK" \
  --env-file "$FRONTEND_ENV_FILE" \
  -p 3002:3002 \
  expensy_frontend

echo "All containers started. Current status:"
docker ps --filter "name=mongo|redis|backend|frontend"
