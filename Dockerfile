# Multi-stage Dockerfile for migration-sample application
# Modify this based on your specific technology stack

# =============================================================================
# FOR NODE.JS/JAVASCRIPT APPLICATIONS
# =============================================================================
FROM node:18-alpine AS node-build

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci --only=production && npm cache clean --force

# Copy source code
COPY . .

# Build the application (if needed)
# RUN npm run build

# =============================================================================
# FOR PYTHON APPLICATIONS
# =============================================================================
FROM python:3.11-slim AS python-build

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements file
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy source code
COPY . .

# =============================================================================
# FOR JAVA/SPRING BOOT APPLICATIONS
# =============================================================================
FROM openjdk:17-jdk-slim AS java-build

# Set working directory
WORKDIR /app

# Copy Maven/Gradle files
COPY pom.xml ./
# OR for Gradle: COPY build.gradle gradle.properties gradlew ./
# OR for Gradle: COPY gradle ./gradle

# Copy source code
COPY src ./src

# Build the application
RUN ./mvnw clean package -DskipTests
# OR for Gradle: RUN ./gradlew build

# =============================================================================
# FINAL PRODUCTION IMAGE
# =============================================================================
# Choose the appropriate base image based on your application type

# For Node.js applications
FROM node:18-alpine AS production

# For Python applications
# FROM python:3.11-slim AS production

# For Java applications
# FROM openjdk:17-jre-slim AS production

# Create non-root user for security
RUN addgroup -g 1001 -S nodejs && \
    adduser -S migration -u 1001

# Set working directory
WORKDIR /app

# Copy built application from build stage
# For Node.js:
COPY --from=node-build --chown=migration:nodejs /app ./

# For Python:
# COPY --from=python-build --chown=migration:migration /app ./

# For Java:
# COPY --from=java-build --chown=migration:migration /app/target/*.jar app.jar

# Install production dependencies only (for Node.js)
# RUN npm ci --only=production && npm cache clean --force

# Create necessary directories
RUN mkdir -p logs data && \
    chown -R migration:nodejs logs data

# Switch to non-root user
USER migration

# Expose the port your application runs on
EXPOSE 3000
# Common ports: 3000 (Node.js), 8000 (Python), 8080 (Java)

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:3000/health || exit 1

# Environment variables
ENV NODE_ENV=production
ENV PORT=3000

# Start the application
# For Node.js:
CMD ["node", "server.js"]

# For Python:
# CMD ["python", "app.py"]
# OR CMD ["gunicorn", "--bind", "0.0.0.0:8000", "app:app"]

# For Java:
# CMD ["java", "-jar", "app.jar"]

# =============================================================================
# DOCKER COMPOSE EXAMPLE (docker-compose.yml)
# =============================================================================
# version: '3.8'
# services:
#   migration-app:
#     build: .
#     ports:
#       - "3000:3000"
#     environment:
#       - NODE_ENV=production
#       - DATABASE_URL=postgresql://user:password@db:5432/migration_db
#     depends_on:
#       - db
#     volumes:
#       - ./logs:/app/logs
#       - ./data:/app/data
#
#   db:
#     image: postgres:15-alpine
#     environment:
#       - POSTGRES_DB=migration_db
#       - POSTGRES_USER=user
#       - POSTGRES_PASSWORD=password
#     volumes:
#       - postgres_data:/var/lib/postgresql/data
#     ports:
#       - "5432:5432"
#
# volumes:
#   postgres_data:

# =============================================================================
# BUILD AND RUN INSTRUCTIONS
# =============================================================================
# 1. Build the image:
#    docker build -t migration-sample .
#
# 2. Run the container:
#    docker run -p 3000:3000 -e NODE_ENV=production migration-sample
#
# 3. Or use docker-compose:
#    docker-compose up -d
#
# 4. Push to registry:
#    docker tag migration-sample your-registry/migration-sample:latest
#    docker push your-registry/migration-sample:latest