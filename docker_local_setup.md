# Docker desktop - local project build containers

## 1. Create the shared network

`docker network create app-network`

## 2. Start MongoDB and Redis

```bash
docker run -d \
  --name mongo \
  --network app-network \
  -e MONGO_INITDB_ROOT_USERNAME=root \
  -e MONGO_INITDB_ROOT_PASSWORD=example \
  -v mongo_data:/data/db \
  -p 27017:27017 \
  mongo:7

docker run -d \
  --name redis \
  --network app-network \
  -v redis_data:/data \
  -p 6379:6379 \
  redis:7-alpine redis-server --requirepass someredispassword

```

## 3. Build and run Backend (from `./expensy_backend`)

```bash
# Build using the Dockerfile inside ./expensy_backend
docker build -t expensy_backend ./expensy_backend

# Run using the .env file inside ./expensy_backend
docker run -d \
  --name backend \
  --network app-network \
  --env-file ./expensy_backend/.env \
  -p 8706:8706 \
  expensy_backend

```

## Build and run Frontend (from `./expensy_frontend`)

```bash

# Build using the Dockerfile inside ./frontend
docker build -t expensy_frontend ./expensy_frontend

# Run the frontend container
docker run -d \
  --name frontend \
  --network app-network \
  -p 3002:3002 \
  expensy_frontend

```

## Quick verification

`docker ps` - confirms `mongo`, `redis`, `backend`, and `frontend` are all `Up`.

`docker logs backend` - confirms it connected to MongoDB and Redis without errors.

Open `http://localhost:3002` in your browser to test the app talking to `http://localhost:8706`.

Tip: If you ever use a Dockerfile with a different name (e.g., `Dockerfile.prod`), add `-f ./backend/Dockerfile.prod` right after docker build.

## Single Bash script file (`start.sh` - Linux/macOS)

```bash

#!/usr/bin/env bash
set -e

NETWORK="app-network"

echo "1. Ensuring Docker network '$NETWORK' exists..."
docker network inspect "$NETWORK" >/dev/null 2>&1 || docker network create "$NETWORK"

echo "2. Removing existing containers (if any)..."
docker rm -f frontend backend redis mongo >/dev/null 2>&1 || true

echo "3. Starting MongoDB..."
docker run -d \
  --name mongo \
  --network "$NETWORK" \
  -e MONGO_INITDB_ROOT_USERNAME=root \
  -e MONGO_INITDB_ROOT_PASSWORD=example \
  -v mongo_data:/data/db \
  -p 27017:27017 \
  mongo:7

echo "4. Starting Redis..."
docker run -d \
  --name redis \
  --network "$NETWORK" \
  -v redis_data:/data \
  -p 6379:6379 \
  redis:7-alpine redis-server --requirepass someredispassword

echo "5. Building and starting Backend..."
docker build -t expensy_backend ./expensy_backend
docker run -d \
  --name backend \
  --network "$NETWORK" \
  --env-file ./backend/.env \
  -p 8706:8706 \
  expensy_backend

echo "6. Building and starting Frontend..."
docker build -t expensy_frontend ./expensy_frontend
docker run -d \
  --name frontend \
  --network "$NETWORK" \
  -p 3002:3002 \
  expensy_frontend

echo "All containers started. Current status:"
docker ps --filter "name=mongo|redis|backend|frontend"

```

**Make it executable and run it:**

```bash

chmod +x start.sh
./start.sh

```

**Verification:** Confirm the final `docker ps` output shows `mongo`, `redis`, `backend`, and `frontend` all with status `Up`, then open `http://localhost:3002`.
