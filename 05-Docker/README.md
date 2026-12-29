
# Docker - Complete Learning Guide

## 1. Introduction

Docker is an essential technology in modern DevOps engineering.

It helps developers and DevOps Engineers build, package, ship, and run applications inside containers.

This section covers Docker fundamentals, image building, container management, networking, security, troubleshooting, and CI/CD integration.

## 2. Docker Learning Topics

| No. | Topic | Documentation |
|---|---|---|
| 1 | Docker Fundamentals | [docker-fundamentals.md](docker-fundamentals.md) |
| 2 | Dockerfile and Image Building | [dockerfile-and-image-building.md](dockerfile-and-image-building.md) |
| 3 | Docker Container Management | [docker-container-management.md](docker-container-management.md) |
| 4 | Docker Volumes and Bind Mounts | [docker-volumes-and-bind-mounts.md](docker-volumes-and-bind-mounts.md) |
| 5 | Docker Networking | [docker-networking.md](docker-networking.md) |
| 6 | Docker Compose | [docker-compose.md](docker-compose.md) |
| 7 | Docker Registry and Docker Hub | [docker-registry-and-docker-hub.md](docker-registry-and-docker-hub.md) |
| 8 | Docker Security Best Practices | [docker-security-best-practices.md](docker-security-best-practices.md) |
| 9 | Docker Troubleshooting | [docker-troubleshooting.md](docker-troubleshooting.md) |
| 10 | Docker in CI/CD Pipeline | [docker-ci-cd.md](docker-ci-cd.md) |

## 3. Skills Covered

After completing this section, you should understand:

- Docker architecture and components.
- Docker images and containers.
- Writing and optimizing Dockerfiles.
- Container lifecycle management.
- Docker volumes and persistent storage.
- Docker networking.
- Multi-container applications using Docker Compose.
- Docker Hub and private registries.
- Azure Container Registry (ACR).
- Docker security practices.
- Container troubleshooting.
- Docker integration with CI/CD pipelines.

## 4. Important Docker Commands

```bash
docker --version
docker info
docker images
docker ps
docker ps -a
docker pull nginx
docker run -d -p 8080:80 nginx
docker stop <container_name>
docker start <container_name>
docker restart <container_name>
docker logs <container_name>
docker inspect <container_name>
docker stats
docker exec -it <container_name> sh
docker build -t myapp:v1 .
docker tag myapp:v1 <username>/myapp:v1
docker push <username>/myapp:v1
docker network ls
docker volume ls
docker compose up -d
docker compose down
```

## 5. Docker in Real DevOps Projects

Docker is commonly used for:

1. Packaging .NET and other applications.
2. Running applications consistently across environments.
3. Building container images in CI/CD pipelines.
4. Publishing images to Docker Hub or ACR.
5. Deploying applications to cloud platforms.
6. Supporting microservices architectures.
7. Running applications on Kubernetes.

## 6. Next Learning Section

After Docker, the next section is:

**06-CI-CD - Continuous Integration and Continuous Delivery**

Topics will include:

- CI/CD Fundamentals
- GitHub Actions
- .NET CI Pipeline
- Azure DevOps Pipelines
- Secrets Management
- Deployment Strategies
- Pipeline Troubleshooting

## 7. Learning Goal

The goal is to develop practical Docker and CI/CD knowledge required for a Junior DevOps Engineer or Azure DevOps Engineer role.

Practical projects and hands-on labs will follow the documentation phase.
