# Architecture – Task 1: Web Server using Docker

## Overview

This task implements a static web server using Nginx running inside a Docker container. The container serves `index.html` from the Nginx default web root and exposes HTTP traffic to the host.

## Components

- **Base Image**: `nginx:1.27-alpine`
  - Official Docker image (small, maintained).
- **Application**: Static HTML page (`src/index.html`).
- **Web Root**: `/usr/share/nginx/html` inside the container.
- **Port**:
  - Container: `80`
  - Host: `8080` (via `-p 8080:80`).

## Dockerfile Design

- Removes default Nginx content.
- Copies `src/` to `/usr/share/nginx/html/`.
- Exposes port 80.
- Defines a `HEALTHCHECK` that hits `http://localhost/` inside the container.

## Best Practices Applied

- Official base image with version pinning (`nginx:1.27-alpine`).
- Alpine for smaller image size.
- Single responsibility container (serves static files only).
- Healthcheck to monitor container readiness and liveness.
