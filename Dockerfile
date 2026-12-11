
# Stage 1: Build React application
FROM node:22-alpine AS builder

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm run build


# Stage 2: Production Nginx server
FROM nginxinc/nginx-unprivileged:alpine

# Temporarily switch to root for security updates
USER root

RUN apk upgrade --no-cache

# Switch back to non-root user
USER 101

# Copy production build
COPY --from=builder /app/dist /usr/share/nginx/html

# Application port
EXPOSE 8080

# Docker health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q --spider http://127.0.0.1:8080/ || exit 1

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
