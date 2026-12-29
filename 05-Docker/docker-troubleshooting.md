# Docker Troubleshooting

## 1. What Is Docker Troubleshooting?

Docker troubleshooting is the process of identifying, analyzing, and fixing problems related to Docker images, containers, networks, volumes, and Docker services.

A DevOps Engineer should know how to investigate Docker issues systematically instead of randomly running commands.

## 2. Docker Troubleshooting Workflow

Follow this sequence when a container has a problem:

1. Check container status.
2. Read container logs.
3. Inspect container configuration.
4. Check running processes and resource usage.
5. Verify network connectivity.
6. Check volume mounts and permissions.
7. Apply a fix and verify the result.

## 3. Essential Troubleshooting Commands

### Check All Containers

```bash
docker ps -a
```

Displays running and stopped containers.

### View Container Logs

```bash
docker logs <container_name>
```

Follow logs continuously:

```bash
docker logs -f <container_name>
```

Show the latest 100 lines:

```bash
docker logs --tail 100 <container_name>
```

### Inspect Container Details

```bash
docker inspect <container_name>
```

Displays detailed information such as configuration, networking, mounts, and state.

### Check Resource Usage

```bash
docker stats
```

Displays CPU, memory, network, and block I/O usage.

### Check Processes Inside a Container

```bash
docker top <container_name>
```

### Execute a Command Inside a Running Container

```bash
docker exec -it <container_name> sh
```

Use `bash` instead of `sh` if Bash is installed in the image.

### View Docker Events

```bash
docker events
```

Displays real-time Docker events.

## 4. Common Docker Problems and Solutions

### Problem 1: Container Exits Immediately

**Possible reasons:**
- Application crashes.
- Incorrect startup command.
- Missing environment variables.
- Application configuration error.

**Troubleshooting:**

```bash
docker ps -a
docker logs <container_name>
docker inspect <container_name>
```

Check the application logs and startup configuration.

### Problem 2: Container Keeps Restarting

**Possible reasons:**
- Application startup failure.
- Incorrect configuration.
- Missing dependencies.
- Health or restart policy issues.

**Troubleshooting:**

```bash
docker ps -a
docker logs <container_name>
docker inspect <container_name>
```

Check the restart policy and application logs before changing the configuration.

### Problem 3: Port Already in Use

**Example:**

```bash
docker run -d -p 8080:80 nginx
```

If host port 8080 is already occupied, Docker cannot bind that port.

**Solution:**

Use another available host port:

```bash
docker run -d -p 8081:80 nginx
```

### Problem 4: Image Pull Failed

**Possible reasons:**
- Incorrect image name.
- Incorrect tag.
- Network connectivity issue.
- Private registry authentication failure.

**Troubleshooting:**

```bash
docker pull nginx:latest
docker images
docker login
```

For private registries, authenticate using the appropriate registry credentials.

### Problem 5: Container Cannot Connect to Another Container

**Possible reasons:**
- Containers are on different networks.
- Incorrect hostname.
- Application is listening on the wrong interface or port.
- Target application is not running.

**Troubleshooting:**

```bash
docker network ls
docker network inspect <network_name>
docker inspect <container_name>
```

Verify that both containers share the intended network and use the correct service or container name.

### Problem 6: Volume Permission Issues

**Possible reasons:**
- Incorrect file ownership.
- Incorrect directory permissions.
- Container process runs as a different user.

**Troubleshooting:**

```bash
docker inspect <container_name>
docker exec -it <container_name> sh
```

Check the mounted directory and its permissions. Apply only the minimum required permission changes.

### Problem 7: Docker Build Failed

**Possible reasons:**
- Incorrect Dockerfile instructions.
- Missing files in the build context.
- Incorrect file paths.
- Dependency installation failure.
- Incorrect `.dockerignore` configuration.

**Troubleshooting:**

```bash
docker build --progress=plain -t myapp .
```

Build without using the cache when necessary:

```bash
docker build --no-cache -t myapp .
```

Check the Dockerfile and `.dockerignore` before rebuilding.

## 5. Understanding Container Exit Codes

| Exit Code | Meaning |
|---|---|
| 0 | Successful execution |
| 1 | General application error |
| 125 | Docker run command failure |
| 126 | Command cannot be executed |
| 127 | Command not found |
| 137 | Process killed with SIGKILL; possible OOM |
| 143 | Process terminated with SIGTERM |

**Important:** Exit code 137 does not always mean an out-of-memory error. Check container events and resource information before concluding.

## 6. Docker Daemon Troubleshooting

On a Linux host using systemd, check Docker service status:

```bash
sudo systemctl status docker
```

Start Docker:

```bash
sudo systemctl start docker
```

Restart Docker:

```bash
sudo systemctl restart docker
```

View Docker service logs:

```bash
sudo journalctl -u docker
```

These commands are platform-dependent. They may not work in WSL environments or managed container platforms.

## 7. Safe Troubleshooting Checklist

Before making changes:

- Check container status.
- Review application logs.
- Inspect container configuration.
- Verify image and tag.
- Check port mappings.
- Verify network connectivity.
- Check volume mounts and permissions.
- Review CPU and memory usage.
- Check Docker daemon status where applicable.
- Verify the fix after applying it.

Avoid deleting containers, images, or volumes until you understand their impact. Commands such as `docker volume prune` and `docker compose down -v` can permanently remove data.

## 8. Docker Troubleshooting in DevOps

In a real DevOps environment, troubleshooting is important during:

- Application deployment.
- CI/CD pipeline execution.
- Container startup failures.
- Production incidents.
- Network connectivity problems.
- Resource utilization issues.
- Image build and registry failures.

A good DevOps Engineer investigates the root cause and documents the solution.

## 9. Interview Questions

**Q1. How do you check why a Docker container stopped?**

Use `docker ps -a` and `docker logs <container_name>`.

**Q2. What does docker inspect do?**

It displays detailed information about a Docker object.

**Q3. How do you monitor container resource usage?**

Use `docker stats`.

**Q4. How do you troubleshoot a container that keeps restarting?**

Check its status, logs, restart policy, and application configuration.

**Q5. What is exit code 137?**

It indicates the process was killed with SIGKILL. An out-of-memory event is one possible cause.

**Q6. How do you troubleshoot a Docker port conflict?**

Check which host port is occupied and use an available port.

**Q7. How do you troubleshoot a failed Docker image build?**

Review build output, Dockerfile instructions, build context, and `.dockerignore`.

## 10. Practical Lab Roadmap

Later, practice these tasks in a suitable Docker environment:

1. Run a container and inspect its status.
2. Stop a container and investigate its logs.
3. Troubleshoot an incorrect port mapping.
4. Investigate a failed image build.
5. Check container resource usage.
6. Investigate container network connectivity.
7. Identify and resolve a volume permission problem.

---

## Summary

Docker troubleshooting is an essential DevOps skill. You should be comfortable using `docker ps`, `docker logs`, `docker inspect`, `docker stats`, and `docker exec` to investigate container problems.
