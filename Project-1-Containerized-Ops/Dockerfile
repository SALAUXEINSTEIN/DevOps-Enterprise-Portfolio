# STAGE 1: Build
FROM node:18-alpine AS builder
WORKDIR /app
RUN echo '{"name": "devops-app", "version": "1.0.0"}' > package.json
RUN echo 'const http = require("http"); http.createServer((req, res) => res.end("Senior DevOps App Running!")).listen(8080);' > app.js

# STAGE 2: Production (Lightweight & Secure)
FROM node:18-alpine
WORKDIR /app
COPY --from=builder /app /app
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser

EXPOSE 8080
CMD ["node", "app.js"]