# Docker Security Best Practices

## 1. What is Docker Security?

Docker Security refers to practices used to protect Docker containers, images, hosts, and containerized applications from security threats.

It helps prevent unauthorized access, vulnerabilities, and data exposure.

## 2. Why is Docker Security Important?

- Protects application data.
- Prevents unauthorized access.
- Reduces security vulnerabilities.
- Protects container environments.
- Improves production reliability.

## 3. Important Docker Security Practices

### 1. Use Trusted Images

- Use official and trusted images.
- Avoid unknown image sources.
- Keep images updated.
- Scan images for vulnerabilities.

### 2. Avoid Running Containers as Root

Run applications using a non-root user whenever possible.

Example:

```dockerfile
FROM ubuntu:22.04

RUN useradd -m appuser

USER appuser

CMD ["whoami"]
```

### 3. Do Not Store Secrets in Dockerfiles

Never hardcode passwords, API keys, or database credentials in Dockerfiles or image layers.

Use secure secret management mechanisms.

### 4. Use Read-Only Filesystems

Where practical, run containers with a read-only root filesystem.

Example:

```bash
docker run --read-only nginx
```

Some applications need writable temporary directories or mounted volumes to work correctly.

### 5. Limit Container Resources

Set CPU and memory limits to prevent resource exhaustion.

Example:

```bash
docker run -d \
  --memory="512m" \
  --cpus="1.0" \
  nginx
```

### 6. Remove Unnecessary Capabilities

Avoid granting containers unnecessary Linux capabilities.

Use the principle of least privilege.

### 7. Scan Docker Images

Image scanning helps identify known vulnerabilities in application dependencies and operating system packages.

Examples of tools:

- Trivy
- Docker Scout
- Snyk Container

## 4. Important Docker Security Commands

```bash
# Inspect container configuration
docker inspect CONTAINER_ID

# View running containers
docker ps

# Check Docker daemon information
docker info

# View container logs
docker logs CONTAINER_ID

# Run a container with limited memory
docker run --memory="512m" nginx

# Run a container with read-only root filesystem
docker run --read-only nginx
```

## 5. Docker Security in DevOps

Docker Security is important in:

- CI/CD pipelines.
- Production deployments.
- Container image scanning.
- Access control.
- Secrets management.
- Infrastructure security.

## 6. Docker Security Interview Questions

**Q1. Why should we avoid running containers as root?**

Running as a non-root user reduces the impact of a container compromise.

**Q2. What is image scanning?**

Image scanning identifies known vulnerabilities in container images.

**Q3. Why should we not store secrets in Dockerfiles?**

Secrets can remain exposed in image layers or build history.

**Q4. What is the principle of least privilege?**

It means giving users and applications only the permissions they need.

**Q5. What is a read-only container filesystem?**

It prevents changes to the container's root filesystem while the container is running.

**Q6. Name some Docker image scanning tools.**

Trivy, Docker Scout, and Snyk Container.

## 7. Practical Lab

Practical implementation will be covered later:

- Run containers as non-root users.
- Configure resource limits.
- Practice read-only containers.
- Scan images using Trivy.
- Review Docker container security settings.
