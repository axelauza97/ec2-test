# syntax=docker/dockerfile:1
FROM node:18-alpine

WORKDIR /app

# Copy package metadata and install (no external deps here, but keeps the pattern)
COPY package*.json ./
RUN npm install --omit=dev

# Copy source
COPY server.js ./

# App will listen on port 3000
EXPOSE 3000

# Start the app
CMD ["npm", "start"]