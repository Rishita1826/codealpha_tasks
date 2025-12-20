# codealpha_tasks

# Task 4 – Web Server using Docker

This directory contains **TASK 1: Web Server using Docker** for the CodeAlpha internship. It implements an Nginx web server running inside a Docker container and serves a static HTML page.

## Objectives

- Learn Docker containerization basics.
- Deploy and manage a web server inside Docker containers.
- Understand container lifecycle and core commands.
- Monitor container health with a Docker `HEALTHCHECK`.
- Practice basic troubleshooting and DevOps-style documentation.

## Project Structure

task_1_webserver_docker/
├─ docker/
│ └─ Dockerfile
├─ src/
│ └─ index.html
├─ docs/
│ ├─ ARCHITECTURE.md
│ ├─ OPERATIONS.md
│ └─ TROUBLESHOOTING.md
└─ README.md

## Prerequisites

- Docker installed and running (`docker --version` should work).
- Git (for version control, if needed).

## Quick Start

From `codealpha_tasks/task_1_webserver_docker`:


Then open:

- http://localhost:8080

## Basic Lifecycle Commands

List running containers
docker ps

List all containers
docker ps -a

Stop container
docker stop codealpha-task1-web

Start container again
docker start codealpha-task1-web

View logs
docker logs codealpha-task1-web

Remove container
docker rm codealpha-task1-web


For more details, see:

- `docs/ARCHITECTURE.md`
- `docs/OPERATIONS.md`
- `docs/TROUBLESHOOTING.md`

## Screenshots

### Web Server Running in Browser
![Web Server](screenshots/webpage_browser.png)

### Container Status in Docker Desktop
![Container Running](screenshots/running_docker_container.png)

### Docker Image
![Docker Image](screenshots/docker_image.png)
