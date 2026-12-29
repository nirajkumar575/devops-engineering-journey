# Docker Security Best Practices

## 1. What is Docker Security?

Docker Security means protecting Docker images, containers, networks, registries, and sensitive application data from security threats.

It helps prevent:

- Unauthorized access.
- Container vulnerabilities.
- Data exposure.
- Privilege escalation.
- Malware execution.
- Credential leakage.

## 2. Run Containers as a Non-Root User

By default, some container images run processes as the root user.

Running applications as a non-root user reduces the impact of certain security vulnerabilities.

Example Dockerfile:

```dockerfile
FROM nginx:stable

USER nginx
```

For custom applications, create a dedicated user with only the permissions required.

Example:

```dockerfile
RUN useradd --system --no-create-home appuser

USER appuser
```

Note: The application must have permission to access its required files and directories.

## 3. Use Trusted Base Images

Always use trusted and maintained base images.

Examples:

- Official Docker Hub images.
- Microsoft official .NET images.
- Verified publisher images.
- Organization-approved private images.

Example:

```dockerfile
FROM mcr.microsoft.com/dotnet/aspnet:8.0
```

Avoid using unknown or untrusted images in production.

## 4. Avoid Using the Latest Tag in Production

The `latest` tag can point to different image contents over time.

Example:

```dockerfile
FROM nginx:latest
```

Prefer a controlled version:

```dockerfile
FROM nginx:1.27
```

For stronger reproducibility, use a verified image digest.

## 5. Do Not Store Secrets in Docker Images

Never store sensitive information directly in:

- Dockerfiles.
- Application source code.
- Image layers.
- Public GitHub repositories.
- Container logs.

Examples of secrets:

- Database passwords.
- API keys.
- Access tokens.
- Private keys.

Use secure secret-management solutions.

For Azure environments, Azure Key Vault is one option.

## 6. Scan Docker Images for Vulnerabilities

Image scanning helps identify known security vulnerabilities in operating system packages and application dependencies.

Examples of scanning tools:

- Docker Scout.
- Trivy.
- Microsoft Defender for Cloud.
- Organization-approved container security scanners.

Example using Trivy:

```bash
trivy image nginx:stable
```

Review the scan results and update vulnerable packages or base images.

## 7. Use Read-Only Containers

A read-only container filesystem prevents applications from modifying the container's writable filesystem.

Example:

```bash
docker run -d \
  --name secure-nginx \
  --read-only \
  nginx:stable
```

Some applications require writable temporary directories. Configure specific writable mounts when needed rather than making the entire filesystem writable.

## 8. Limit Container Capabilities

Linux capabilities control specific privileged operations.

Docker drops many capabilities by default, but additional restrictions can improve security.

Example:

```bash
docker run -d \
  --name secure-app \
  --cap-drop=ALL \
  nginx:stable
```

Only add back capabilities that the application genuinely requires.

## 9. Avoid Privileged Containers

Avoid using:

```bash
docker run --privileged nginx
```

Privileged containers receive significantly expanded access to host resources.

Use the minimum permissions necessary for the application.

## 10. Apply Resource Limits

Resource limits help prevent a container from consuming excessive host resources.

Example:

```bash
docker run -d \
  --name limited-app \
  --memory="256m" \
  --cpus="0.5" \
  nginx:stable
```

These settings limit the container's memory and CPU usage.

## 11. Secure Docker Networks

Best practices:

- Use user-defined networks.
- Avoid exposing unnecessary ports.
- Keep databases on private application networks.
- Restrict external access.
- Review network connectivity.
- Use TLS for sensitive communication where appropriate.

Example:

```bash
docker network create backend-network
```

## 12. Secure Docker Registry Access

Container registries may contain private application images.

Follow these practices:

1. Use strong authentication.
2. Prefer access tokens or workload identity where supported.
3. Apply least-privilege permissions.
4. Protect registry credentials.
5. Scan images before deployment.
6. Remove outdated images according to retention policies.

## 13. Docker Security in CI/CD

A secure CI/CD pipeline should include:

1. Source code checks.
2. Dependency scanning.
3. Docker image building.
4. Image vulnerability scanning.
5. Image publishing to a trusted registry.
6. Controlled deployment.
7. Runtime monitoring.

Never print passwords, tokens, or secret values in pipeline logs.

## 14. Important Docker Security Commands

```bash
# Inspect image details
docker image inspect nginx:stable

# Inspect container details
docker inspect secure-nginx

# View running containers
docker ps

# Check container processes
docker top secure-nginx

# View container logs
docker logs secure-nginx

# Check Docker daemon version
docker version
```

These commands help inspect Docker resources. They do not replace vulnerability scanning or a full security assessment.

## 15. Docker Security Best Practices Checklist

- [ ] Use trusted base images.
- [ ] Use controlled image versions.
- [ ] Run applications as non-root users.
- [ ] Avoid storing secrets in images.
- [ ] Scan images for vulnerabilities.
- [ ] Avoid privileged containers.
- [ ] Drop unnecessary Linux capabilities.
- [ ] Use read-only filesystems where possible.
- [ ] Apply CPU and memory limits.
- [ ] Restrict network access.
- [ ] Secure registry credentials.
- [ ] Update base images regularly.
- [ ] Monitor containers in production.

## 16. Docker Security Interview Questions

**Q1. What is Docker Security?**

Docker Security protects images, containers, networks, and sensitive data from unauthorized access and vulnerabilities.

**Q2. Why should containers run as non-root users?**

Running as non-root reduces the impact of vulnerabilities and limits permissions inside the container.

**Q3. Why should we avoid the latest tag in production?**

Because the tag can point to different image contents over time, making deployments less predictable.

**Q4. What is Docker image scanning?**

Image scanning identifies known vulnerabilities in container images and their dependencies.

**Q5. What is a privileged container?**

A privileged container receives significantly expanded access to host resources and should be avoided unless absolutely necessary.

**Q6. What is a read-only container?**

It is a container whose root filesystem is configured as read-only.

**Q7. What are Linux capabilities?**

They divide traditional root privileges into smaller permissions that can be individually controlled.

**Q8. Why should secrets not be stored in Dockerfiles?**

Secrets may remain exposed in image layers, source control, or build history.

**Q9. What is the principle of least privilege?**

It means giving users and applications only the permissions they need.

**Q10. How can Docker images be scanned?**

Tools such as Trivy and Docker Scout can scan images for known vulnerabilities.

## 17. Practical Lab Roadmap

Practical implementation will be covered later:

- Create a non-root Docker image.
- Inspect container users.
- Run a read-only container.
- Apply resource limits.
- Drop unnecessary capabilities.
- Scan an image using Trivy.
- Review Docker image vulnerabilities.
- Secure registry credentials.
- Create a basic container security checklist.

## 18. Important DevOps Note

Docker security is an ongoing responsibility.

A secure container deployment requires trusted images, least-privilege access, protected secrets, vulnerability scanning, network restrictions, and continuous monitoring.
