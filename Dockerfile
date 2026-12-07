FROM node:20-alpine

WORKDIR /app

# 1. Install backend dependencies first (caches layer for faster builds)
COPY backend/package*.json ./backend/
RUN cd backend && npm ci --omit=dev

# 2. Copy backend and frontend files while keeping relative paths intact
COPY backend/ ./backend/
COPY frontend/ ./frontend/

# 3. Run the Express + WebSocket server
WORKDIR /app/backend
EXPOSE 3000
CMD ["node", "server.js"]
