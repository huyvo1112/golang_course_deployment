# Bookmark Management System – Deployment

## 1. Overview

This repository contains the deployment configuration for the Bookmark Management System.

The application is deployed on a Linux VM using Docker Compose.

**Main components:**
- **Bookmark Service:** Go backend API.
- **Redis:** Data storage.
- **Portal:** Frontend application.
- **Nginx:** Reverse proxy for routing incoming requests.

## 2. System Architecture

```mermaid
flowchart TB
    User["User / Browser"]

    subgraph VM["Linux Virtual Machine"]
        Nginx["Nginx<br/>Port 80"]

        subgraph Docker["Docker Compose Network"]
            Portal["Portal<br/>Port 3000"]
            API["Bookmark Service<br/>Go API :8080"]
            Redis[("Redis<br/>Port 6379")]
        end

        Nginx -->|"/"| Portal
        Nginx -->|"/api/bookmark_service/"| API
        API --> Redis
    end

    User -->|"HTTP Request"| Nginx
```

### Request Routing

| URL Path | Destination |
|---|---|
| `/` | Portal |
| `/api/bookmark_service/*` | Bookmark Service |

## 3. Docker Images

| Service | Docker Image |
|---|---|
| Bookmark Service | `hhuy1993/golang-course:v1.0.0` |
| Portal | `ebvn/bookmark-app-portal:dev` |
| Redis | `redis:alpine` |
| Nginx | `nginx:alpine` |

## 4. Deployment

### Prerequisites

- Linux VM
- Docker
- Docker Compose
- Git

Install required packages (Ubuntu/Debian):

```bash
sudo apt update
sudo apt install docker.io docker-compose git -y
```

Start Docker:

```bash
sudo systemctl enable --now docker
```

### Deploy Application

Clone the deployment repository:

```bash
git clone YOUR_DEPLOYMENT_REPOSITORY_URL
cd golang_course_deployment
```

Start all services:

```bash
docker-compose up -d
```

Check container status:

```bash
docker-compose ps
```

View logs:

```bash
docker-compose logs -f
```

## 5. Access Application

Open the application using the VM public IP:

```text
http://YOUR_VM_PUBLIC_IP
```

Backend API:

```text
http://YOUR_VM_PUBLIC_IP/api/bookmark_service/
```

Health check:

```bash
curl http://YOUR_VM_PUBLIC_IP/api/bookmark_service/health-check
```

## 6. Useful Commands

| Command | Description |
|---|---|
| `docker-compose up -d` | Start all services |
| `docker-compose down` | Stop all services |
| `docker-compose ps` | Check service status |
| `docker-compose logs -f nginx` | View Nginx logs |
| `docker-compose pull` | Pull latest images |
| `docker-compose up -d --force-recreate` | Recreate containers |

