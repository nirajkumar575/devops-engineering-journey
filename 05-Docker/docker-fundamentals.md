# Docker Fundamentals

## 1. What is Docker?

Docker is an open-source platform used to build, package, and run applications inside containers.

Containers provide a consistent environment for applications across development, testing, and production.

## 2. What is a Container?

A container is a lightweight, isolated environment that contains an application and its required dependencies.

Containers share the host operating system kernel.

## 3. What is a Docker Image?

A Docker Image is a read-only template used to create Docker containers.

It contains:
- Application code
- Runtime
- Libraries
- Dependencies
- Configuration

## 4. What is a Dockerfile?

A Dockerfile is a text file containing instructions to build a Docker image.

Example:

```dockerfile
FROM ubuntu:22.04

WORKDIR /app

COPY . .

CMD ["bash"]
```

## 5. Docker vs Virtual Machine

| Docker Container | Virtual Machine |
|---|---|
| Lightweight | Usually heavier |
| Shares host OS kernel | Runs its own guest OS |
| Starts quickly | Usually takes longer to start |
| Uses fewer resources in many cases | Usually uses more resources |
| Application-level isolation | Hardware-level virtualization |

## 6. Important Docker Components

- Docker Client: Sends commands to Docker.
- Docker Daemon: Builds and manages Docker objects.
- Docker Image: Template for creating containers.
- Docker Container: Running or stopped instance of an image.
- Docker Hub: Registry for sharing Docker images.
- Dockerfile: Instructions for building images.

## 7. Docker in DevOps

Docker is commonly used in DevOps for:

- Application packaging.
- Consistent development environments.
- Microservices deployment.
- CI/CD pipeline integration.
- Application portability.
- Container-based deployment.

## 8. Important Docker Commands

```bash
# Check Docker version
docker --version

# Download an image
docker pull ubuntu

# List downloaded images
docker images

# Run a container
docker run ubuntu

# List running containers
docker ps

# List all containers
docker ps -a

# Stop a container
docker stop CONTAINER_ID

# Remove a container
docker rm CONTAINER_ID

# Remove an image
docker rmi IMAGE_NAME
```

## 9. Docker Interview Questions

**Q1. What is Docker?**

Docker is a platform used to package and run applications inside containers.

**Q2. What is a Docker Image?**

A Docker Image is a read-only template used to create containers.

**Q3. What is a Docker Container?**

A Docker Container is an isolated environment created from a Docker Image.

**Q4. What is a Dockerfile?**

A Dockerfile contains instructions to build a Docker Image.

**Q5. What is Docker Hub?**

Docker Hub is a registry used to store and share Docker Images.

**Q6. What is the difference between an image and a container?**

An image is a template, while a container is an instance created from that image.

## 10. Practical Lab

Practical implementation will be covered later:

- Install Docker.
- Pull an Ubuntu image.
- Create and run containers.
- Manage containers.
- Build a custom Docker image.
- Run a .NET application inside Docker.
