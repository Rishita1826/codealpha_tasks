# Architecture – Task 2: Jenkins Remoting Project

## System Overview

This project implements Jenkins distributed build architecture using a controller-agent pattern. The controller manages job scheduling and UI, while agents execute the actual build tasks.

## Components

### 1. Jenkins Controller (Master)

- **Base Image**: `jenkins/jenkins:lts`
- **Purpose**: Job scheduling, UI, and agent coordination
- **Ports**: 
  - 8080 - Web UI
  - 50000 - Agent communication (JNLP)
- **Pre-installed Plugins**:
  - SSH Slaves
  - SSH Agent
  - Credentials Binding
  - Docker Workflow
  - Workflow Aggregator

### 2. Jenkins Agents

Built from Ubuntu 22.04 with:
- OpenSSH Server for remote connection
- OpenJDK 17 for running Jenkins remoting
- Git, curl, wget for build operations
- Dedicated jenkins user with home directory

**Agent Configurations:**

| Agent | Label | Purpose | Executors |
|-------|-------|---------|-----------|
| agent-linux | `linux build` | Build operations | 2 |
| agent-test | `test docker` | Test execution | 2 |

## Network Architecture

All containers run in a custom bridge network (`jenkins-network`):

jenkins-controller:8080 ←→ [Host]
↓ (SSH port 22)
jenkins-agent-linux
jenkins-agent-test


Agents connect to controller via SSH on port 22 within the Docker network.

## Data Persistence

- **Volume**: `jenkins-data` mounted at `/var/jenkins_home`
- Stores: jobs, configurations, build history, plugins, credentials

## Agent Connection Flow

1. Controller initiates SSH connection to agent hostname
2. Authenticates using stored credentials (username/password)
3. Copies `remoting.jar` to agent via SFTP
4. Starts Java agent process on remote machine
5. Establishes bidirectional communication channel
6. Agent registers with controller and becomes available

## Security Model

- Agents isolated from each other (separate containers)
- Controller does not execute builds (usage restriction)
- Password authentication over internal Docker network
- Agent workspace isolation (`/home/jenkins/agent`)
