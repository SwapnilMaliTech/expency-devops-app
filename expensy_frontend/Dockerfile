# Stage 1: Build the application
FROM node:18-alpine AS builder
WORKDIR /app

COPY package.json package-lock.json ./
# Install ALL dependencies (including devDependencies like autoprefixer needed for build)
RUN npm install && npm cache clean --force

# Copy app code (including .env.local)
COPY . .

# Build Next.js
RUN npm run build

# Stage 2: Production runner (smaller final image)
FROM node:18-alpine AS runner
WORKDIR /app

ENV NODE_ENV=production

# Copy only production dependencies and built artifacts
COPY package.json package-lock.json ./
RUN npm install --omit=dev && npm cache clean --force

COPY --from=builder /app/.next ./.next
COPY --from=builder /app/public ./public
COPY --from=builder /app/next.config.* ./

EXPOSE 3002

# Start Next.js directly without rebuilding
CMD ["npx", "next", "start"]