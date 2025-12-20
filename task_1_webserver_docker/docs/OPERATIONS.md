# Operations – Task 1: Web Server using Docker

## Build Image

From `codealpha_tasks/task_1_webserver_docker`:


## Run Container


- `-d`: Detached mode.
- `-p 8080:80`: Map host port 8080 to container port 80.
- `--name`: Assigns a readable name.

## Access Application

Open in browser:

- http://localhost:8080

## Container Lifecycle

List running containers
docker ps

List all containers (including stopped)
docker ps -a

Stop
docker stop codealpha-task1-web

Start
docker start codealpha-task1-web

Restart
docker restart codealpha-task1-web

Remove container
docker rm codealpha-task1-web

## Logs & Inspection

## Healthcheck

The Dockerfile defines a `HEALTHCHECK` that performs an HTTP request to `http://localhost/` inside the container.

To view health status:


The `STATUS` column will show `health: healthy` or `unhealthy` once the healthcheck runs.


