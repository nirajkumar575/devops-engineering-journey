# Docker Registry and Docker Hub

## 1. What is a Docker Registry?

A Docker Registry is a storage and distribution system used to store and share Docker Images.

Developers can push images to a registry and pull them whenever required.

## 2. What is Docker Hub?

Docker Hub is a cloud-based public and private Docker Image registry.

It allows developers to:

- Store Docker Images.
- Share images with other developers.
- Download official images.
- Manage image repositories.
- Access public and private repositories.

Website: https://hub.docker.com/

## 3. Types of Docker Registries

### Public Registry
Allows users to access publicly available images.

Example:
- Docker Hub public repositories.

### Private Registry
Restricts image access to authorized users.

Examples:
- Private Docker Hub repositories.
- Azure Container Registry (ACR).
- Amazon Elastic Container Registry (ECR).
- Google Artifact Registry.

## 4. Important Docker Registry Commands

```bash
# Login to Docker Hub
docker login

# Logout from Docker Hub
docker logout

# Build an image
docker build -t myapp:1.0 .

# Tag an image for Docker Hub
docker tag myapp:1.0 USERNAME/myapp:1.0

# Push an image to Docker Hub
docker push USERNAME/myapp:1.0

# Pull an image from Docker Hub
docker pull USERNAME/myapp:1.0

# List local Docker images
docker images
```

Replace `USERNAME` with your Docker Hub username.

## 5. What is Image Tagging?

Image tagging assigns a name and version to a Docker Image.

Example:

```bash
docker tag myapp:1.0 nirajkumar575/myapp:1.0
```

The image name follows this format:

`USERNAME/REPOSITORY:TAG`

## 6. Docker Image Push and Pull Workflow

1. Build a Docker Image.
2. Login to Docker Hub.
3. Tag the image.
4. Push the image to Docker Hub.
5. Pull the image from another machine.
6. Run a container using the pulled image.

## 7. What is Azure Container Registry (ACR)?

Azure Container Registry is a managed private registry service provided by Microsoft Azure.

It is used to store and manage container images and related artifacts.

Common uses:

- Store application images.
- Integrate with Azure DevOps.
- Integrate with GitHub Actions.
- Deploy container images to Azure services.
- Manage private container repositories.

## 8. Docker Hub vs Azure Container Registry

| Docker Hub | Azure Container Registry |
|---|---|
| Cloud-based image registry | Azure-managed registry |
| Public and private repositories | Private registry service |
| General-purpose image sharing | Azure ecosystem integration |
| Supports Docker workflows | Supports OCI-compatible artifacts |

## 9. Docker Registry in DevOps

Registries are used in CI/CD pipelines to:

- Store build artifacts.
- Share images between environments.
- Version application releases.
- Deploy images to production.
- Maintain image availability.

## 10. Interview Questions

**Q1. What is a Docker Registry?**

A Docker Registry stores and distributes Docker Images.

**Q2. What is Docker Hub?**

Docker Hub is a cloud-based registry used to store and share Docker Images.

**Q3. What is the difference between Docker Push and Docker Pull?**

Push uploads an image to a registry, while Pull downloads an image from a registry.

**Q4. What is Azure Container Registry?**

ACR is a managed Azure service for storing and managing container images.

**Q5. What is image tagging?**

Image tagging identifies an image with a repository name and version.

**Q6. Why do we use private registries?**

Private registries help organizations control access to their container images.

## 11. Practical Lab

Practical implementation will be covered later:

- Create a Docker Hub account.
- Create an image repository.
- Build and tag an image.
- Push the image to Docker Hub.
- Pull the image.
- Explore Azure Container Registry.
