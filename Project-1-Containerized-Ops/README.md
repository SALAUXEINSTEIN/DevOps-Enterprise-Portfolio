# Project 1: Containerized Microservices & Automated Operations

## 📌 Overview
This project demonstrates Senior-level foundational DevOps skills. It features automated server health monitoring using Bash scripting, and a secure, multi-stage containerized architecture using Docker and Docker Compose.

## 🛠️ Architecture & Technologies
- **Bash Scripting:** Automated health checks (`set -e` strict mode, `awk` data extraction).
- **Docker:** Multi-stage builds reducing image size by ~80%, implementing non-root user security.
- **Docker Compose:** Multi-container orchestration, custom bridge networking, and service dependency mapping.

## 🚀 How to Run Locally
1. **System Monitoring:** `chmod +x system_monitor.sh && ./system_monitor.sh`
2. **Spin up Microservices:** `docker compose up -d`