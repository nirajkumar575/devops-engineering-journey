# Azure Container Registry (ACR)

## 1. Introduction

Azure Container Registry (ACR) is a managed private Docker container registry provided by Microsoft Azure.

It allows organizations to build, store, manage, and distribute container images and related artifacts.

ACR works with:
- Docker
- Kubernetes
- Azure Kubernetes Service (AKS)
- Azure Container Apps
- Azure DevOps
- GitHub Actions

## 2. What is a Container Registry?

A Container Registry is a centralized location where container images are stored.

For example, after building a Docker image for an ASP.NET Core application, you can push that image to Azure Container Registry.

```text
Developer
    |
    |
Dockerfile
    |
    |
Docker Build
    |
    |
Docker Image
    |
    |
Azure Container Registry
    |
    |
AKS / App Service / Container Apps
```

## 3. What is Azure Container Registry?

ACR is Azure's managed container registry service.

Example registry name:

```text
mycompanyacr.azurecr.io
```

An image stored in ACR might have this name:

```text
mycompanyacr.azurecr.io/mywebapp:v1
```

Here:

| Component | Meaning |
|---|---|
| mycompanyacr.azurecr.io | Registry login server |
| mywebapp | Repository name |
| v1 | Image tag |

Registry names must be globally unique and follow Azure naming rules.

## 4. Important ACR Features

| Feature | Purpose |
|---|---|
| Private Registry | Stores container images privately |
| Image Management | Manages repositories and image tags |
| Authentication | Controls access to registry |
| Geo-Replication | Replicates registry content across regions in supported tiers |
| Security Scanning | Integrates with supported vulnerability assessment solutions |
| Webhooks | Notifies external systems about registry events |
| Automated Tasks | Supports automated image builds and maintenance tasks |

## 5. ACR vs Docker Hub

| Feature | Azure Container Registry | Docker Hub |
|---|---|---|
| Provider | Microsoft Azure | Docker |
| Cloud Integration | Azure services | Docker ecosystem |
| Private Images | Yes | Yes, subject to plan |
| Authentication | Microsoft Entra ID and supported registry credentials | Docker authentication |
| Azure Integration | Native | External integration |
| Use Case | Azure-focused container workloads | General container image distribution |

## 6. Create an Azure Container Registry

Azure CLI command:

```bash
az acr create \
  --resource-group DevOps-Practice-RG \
  --name mycompanyacr \
  --sku Basic \
  --location centralindia
```

Replace `mycompanyacr` with a globally unique registry name.

ACR pricing tiers include Basic, Standard, and Premium. Features and costs differ by tier.

## 7. Login to ACR

```bash
az acr login --name mycompanyacr
```

This command authenticates Docker to the registry using your Azure credentials and the supported authentication flow.

## 8. Build a Docker Image

Example Dockerfile for an ASP.NET Core application:

```dockerfile
FROM mcr.microsoft.com/dotnet/aspnet:8.0

WORKDIR /app

COPY publish/ .

EXPOSE 8080

ENTRYPOINT ["dotnet", "YourApp.dll"]
```

Build the image:

```bash
docker build -t mywebapp:v1 .
```

This example assumes that the application has already been published into the `publish` directory.

## 9. Tag the Docker Image

Before pushing an image, tag it with the ACR login server.

```bash
docker tag mywebapp:v1 mycompanyacr.azurecr.io/mywebapp:v1
```

The tag tells Docker which registry and repository should receive the image.

## 10. Push the Image to ACR

```bash
docker push mycompanyacr.azurecr.io/mywebapp:v1
```

The image is now stored in your Azure Container Registry.

## 11. Pull an Image from ACR

```bash
docker pull mycompanyacr.azurecr.io/mywebapp:v1
```

This downloads the image from ACR to your local Docker environment.

## 12. List ACR Repositories

```bash
az acr repository list \
  --name mycompanyacr \
  --output table
```

List image tags:

```bash
az acr repository show-tags \
  --name mycompanyacr \
  --repository mywebapp \
  --output table
```

Show registry details:

```bash
az acr show \
  --name mycompanyacr \
  --resource-group DevOps-Practice-RG \
  --output table
```

## 13. ACR Authentication and Security

ACR supports authentication and authorization through Microsoft Entra ID and registry-specific mechanisms.

Important security practices:

1. Prefer Microsoft Entra ID authentication.
2. Use managed identities where supported.
3. Assign only the required permissions.
4. Avoid sharing admin credentials.
5. Keep production images private.
6. Scan images for vulnerabilities using supported security tools.
7. Use trusted base images.
8. Keep images updated.
9. Use immutable or controlled release tags where appropriate.
10. Enable network restrictions when required and supported by your registry tier.

**Important:** The ACR admin account is disabled by default. Enable it only when there is a specific requirement and use it carefully.

## 14. ACR Integration with CI/CD

ACR can be integrated with GitHub Actions or Azure DevOps.

Example workflow:

```text
Developer Pushes Code
         |
         |
GitHub Repository
         |
         |
GitHub Actions
         |
         |
Build Docker Image
         |
         |
Run Security Checks
         |
         |
Push Image to ACR
         |
         |
Deploy to AKS
```

This workflow helps automate container image delivery.

## 15. Common Troubleshooting

| Problem | Possible Cause |
|---|---|
| Login failed | Authentication issue |
| Push denied | Missing registry permissions |
| Image not found | Incorrect repository or tag |
| Docker push failed | Incorrect registry URL |
| Access denied | Role assignment or network restriction |
| Image pull failed | Missing AKS or workload identity permissions |

Useful commands:

```bash
az acr check-health --name mycompanyacr
```

```bash
az acr repository list --name mycompanyacr --output table
```

```bash
docker images
```

## 16. Interview Questions and Answers

**Q1. What is Azure Container Registry?**

ACR is a managed private registry service used to store and manage container images in Azure.

**Q2. What is a Docker image?**

A Docker image is a packaged, read-only template containing the application and its required dependencies.

**Q3. What is the purpose of ACR?**

It provides centralized storage and distribution of container images for deployment platforms.

**Q4. What is the difference between Docker Hub and ACR?**

Docker Hub is a general container registry, while ACR is Microsoft's managed registry with native Azure integration.

**Q5. How do you push an image to ACR?**

Authenticate to ACR, tag the image with the registry login server, and run `docker push`.

**Q6. How can AKS access images stored in ACR?**

AKS can use an appropriate managed identity or configured identity with the required registry permissions.

**Q7. What is an ACR repository?**

A repository is a logical collection of container images with the same name and different tags.

**Q8. What is the purpose of image tagging?**

Tags identify image versions, such as `v1`, `v2`, or a release-specific identifier.

## 17. Practical Lab (Future)

We will perform these tasks:

1. Create an Azure Container Registry.
2. Build a Docker image for an ASP.NET Core application.
3. Authenticate to ACR.
4. Tag the Docker image.
5. Push the image to ACR.
6. View repositories and image tags.
7. Pull the image.
8. Configure AKS access to ACR.

**Cost Warning:** ACR can incur storage and other usage charges. Check current pricing before creating a registry. Delete unused resources after completing the lab.

## 18. Summary

- ACR is Azure's managed container registry.
- It stores and distributes container images.
- Docker images can be pushed and pulled using ACR.
- ACR integrates with AKS and CI/CD pipelines.
- Microsoft Entra ID and managed identities help secure access.

**DevOps Engineer Tip:** Learn the complete workflow: Docker Build → ACR Push → AKS Deployment. This is an important real-world Azure DevOps skill.
