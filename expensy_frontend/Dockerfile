# Stage 1: Build the application
FROM node:18-alpine AS builder
WORKDIR /app

COPY package.json package-lock.json ./
# Use npm ci for faster, cleaner installs and remove npm cache immediately
RUN npm ci && npm cache clean --force

# Copy app code (including .env.production)
COPY . .

# Build Next.js (reads NEXT_PUBLIC_API_URL from .env.production)
RUN npm run build

# Stage 2: Production runner (smaller final image)
FROM node:18-alpine AS runner
WORKDIR /app

ENV NODE_ENV=production
ENV HOSTNAME="0.0.0.0"
ENV PORT=3002

# Copy only production dependencies and built artifacts
COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force

COPY --from=builder /app/.next ./.next
COPY --from=builder /app/public ./public
COPY --from=builder /app/next.config.* ./

EXPOSE 3002

# Start Next.js directly without rebuilding
CMD ["npx", "next", "start", "-H", "0.0.0.0", "-p", "3002"]