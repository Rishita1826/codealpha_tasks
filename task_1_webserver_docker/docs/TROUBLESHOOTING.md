# Troubleshooting – Task 1: Web Server using Docker

## 1. Page not loading on http://localhost:8080

**Symptoms**

- Browser shows connection error or blank page.

**Checks**

1. Verify container is running:


2. If not running, start it:


3. Confirm port mapping:


## 2. Container exits immediately

**Checks**

1. View logs:


2. Common causes:
   - Invalid image tag.
   - Missing or mis-copied `index.html`.

**Fix**

- Ensure `src/index.html` exists.
- Rebuild image:


## 3. Health status is UNHEALTHY

**Checks**

1. Inspect health details:


2. Exec into container to test:


**Fix**

- Ensure Nginx is running and `index.html` is present in `/usr/share/nginx/html`.
- Rebuild and restart container if needed.
