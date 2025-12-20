# task_1_webserver_docker/docker/Dockerfile

# Use official Nginx image (Alpine = small + efficient)
FROM nginx:1.27-alpine

# Set working directory to Nginx default web root
WORKDIR /usr/share/nginx/html

# Remove default Nginx index file if present
RUN rm -f /usr/share/nginx/html/*

# Copy static site from build context into container
COPY ./src/ /usr/share/nginx/html/

# Expose HTTP port
EXPOSE 80

# Simple healthcheck: fail if HTTP endpoint is not reachable
HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD wget -qO- http://localhost/ || exit 1

# Use default Nginx CMD (configured to run in foreground in base image)
