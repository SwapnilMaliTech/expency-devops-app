# Stage 1: Build TypeScript
FROM node:18-alpine AS builder
WORKDIR /app

COPY package.json package-lock.json ./
# Install all dependencies (including typescript and @types/* needed for building)
RUN npm ci

# Copy tsconfig.json and source files
COPY . .

# Compile TypeScript -> generates /app/dist (or /app/build depending on your tsconfig.json)
RUN npm run build


# Stage 2: Production runner
FROM node:18-alpine AS runner
WORKDIR /app

ENV NODE_ENV=production

# Install only production dependencies and clear npm cache in the same layer
COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force

# Copy only the compiled output from the builder stage
# NOTE: If your tsconfig.json outputs to "build" instead of "dist", change both "dist" to "build"
COPY --from=builder /app/dist ./dist

EXPOSE 8706

# Run as non-root user for security
USER node

CMD ["npm", "start"]