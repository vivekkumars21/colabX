
# Stage 1: Build frontend
FROM node:20-alpine AS frontend-builder

WORKDIR /app

# Copy package files first
COPY ./frontend/package*.json ./

# Install Linux dependencies
RUN npm ci

# Copy frontend source
COPY ./frontend/ ./

# Build frontend
RUN npm run build


# Stage 2: Setup backend
FROM node:20-alpine AS backend

WORKDIR /app

# Install backend dependencies
COPY ./backend/package*.json ./
RUN npm ci

# Copy backend source
COPY ./backend/ ./

# Copy frontend build into backend public directory
COPY --from=frontend-builder /app/dist ./public

EXPOSE 3000

CMD ["node", "server.js"]
