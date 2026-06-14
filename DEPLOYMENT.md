# NexHire Production Deployment Guide

## Prerequisites
- Docker & Docker Compose
- MongoDB Atlas Account
- Redis Cloud Account
- Cloudinary Account
- Groq AI API Key

## 1. Environment Configuration
Create a `.env` file in the `backend/` directory based on `.env.example`.

## 2. Infrastructure Setup
Using Docker Compose:
```bash
docker-compose up -d
```

## 3. Database Indexing
Run the migration script to ensure all MongoDB indexes are created:
```bash
cd backend && npm run migrate
```

## 4. Nginx Configuration
Copy the `nginx.conf` to your server's `/etc/nginx/conf.d/` and restart Nginx.

## 5. Monitoring
- Use **PM2** for process management if not using Docker.
- Use **Sentry** for error tracking.
- Monitor Redis performance for caching efficiency.
