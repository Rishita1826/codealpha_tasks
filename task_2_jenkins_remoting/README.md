# Task 2 – Jenkins Remoting Project

This project demonstrates Jenkins distributed build architecture using remote agents connected via SSH. It showcases how to distribute build workloads across multiple nodes, implement security best practices, and manage Jenkins agents using Docker containers.

## Objectives

- Set up Jenkins Remoting to connect remote Jenkins nodes
- Distribute build loads across different machines securely
- Run jobs on various architectures using agent labels
- Improve security using node isolation and credential management
- Gain hands-on experience with Jenkins remote execution capabilities

## Architecture

**Components:**
- 1 Jenkins Controller (master) - Port 8080
- 2 Jenkins SSH Agents (agent-linux, agent-test)
- Docker network for internal communication
- Persistent volume for Jenkins data

All components run in Docker containers orchestrated via docker-compose.

## Quick Start

### Prerequisites

- Docker Desktop installed and running
- 4GB+ RAM available for containers
- Ports 8080 and 50000 available

### Start Jenkins Environment
cd task_2_jenkins_remoting
docker-compose build
docker-compose up -d


### Access Jenkins

- URL: http://localhost:8080
- Username: `admin`
- Password: `admin123`

### Verify Agents

1. Go to **Manage Jenkins** → **Nodes**
2. Both `agent-linux` and `agent-test` should show as online

### Run Demo Jobs

- `Test-Build-Linux` - Runs on Linux agent
- `Test-Docker-Job` - Runs on Test agent

## Project Structure

task_2_jenkins_remoting/
├── docker-compose.yml
├── jenkins-controller/
│ └── Dockerfile
├── jenkins-agent/
│ ├── Dockerfile
│ └── entrypoint.sh
├── docs/
│ ├── ARCHITECTURE.md
│ ├── SETUP-GUIDE.md
│ ├── SECURITY.md
│ └── TROUBLESHOOTING.md
└── README.md


## Key Features Demonstrated

✅ **Distributed Builds** - Jobs distributed using agent labels  
✅ **SSH Authentication** - Secure password-based agent connection  
✅ **Controller Isolation** - No builds run on controller (best practice)  
✅ **Docker Orchestration** - Multi-container setup with docker-compose  
✅ **Persistent Storage** - Jenkins data preserved across restarts  

## Documentation

- [Architecture & Design](docs/ARCHITECTURE.md)
- [Complete Setup Guide](docs/SETUP-GUIDE.md)
- [Security Practices](docs/SECURITY.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)

## Stopping the Environment

docker-compose down

text

To remove all data (clean reset):

docker-compose down -v

text
undefineds

## Screenshots

### All Agents Connected
![Jenkins Nodes](screenshots/nodes_page.png)

### Distributed Build Execution
![Linux Agent Job](screenshots/linux_console.png)

![Test Agent Job](screenshots/test_console.png)

### Docker Environment
![Docker Containers](screenshots/docker_containers.png)
