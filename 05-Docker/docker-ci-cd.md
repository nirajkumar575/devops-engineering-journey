# Docker in CI/CD Pipeline

## 1. What Is Docker CI/CD?

Docker CI/CD is the process of automatically building, testing, scanning, and publishing Docker images through a Continuous Integration and Continuous Delivery pipeline.

It helps DevOps teams deliver applications consistently and reliably.

## 2. Docker CI/CD Workflow

A typical Docker CI/CD workflow:

1. Developer pushes code to GitHub.
2. CI/CD pipeline starts automatically.
3. Pipeline checks out the source code.
4. Application tests are executed.
5. Docker image is built.
6. Docker image is scanned for vulnerabilities.
7. Image is tagged.
8. Image is pushed to a container registry.
9. Deployment process pulls and runs the image.

## 3. Docker CI/CD Architecture

```text
Developer
    |
    v
GitHub Repository
    |
    v
CI/CD Pipeline
    |
    v
Build Application
    |
    v
Run Tests
    |
    v
Build Docker Image
    |
    v
Security Scan
    |
    v
Push Image to Registry
    |
    v
Deploy Application
```

## 4. Docker with GitHub Actions

GitHub Actions can automate Docker image building and publishing.

Example workflow file:

**File:** `.github/workflows/docker-build.yml`

```yaml
name: Docker Build and Push

on:
  push:
    branches:
      - main

jobs:
  docker:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout Code
        uses: actions/checkout@v4

      - name: Set up Docker Buildx
        uses: docker/setup-buildx-action@v3

      - name: Login to Docker Hub
        uses: docker/login-action@v3
        with:
          username: ${{ secrets.DOCKER_USERNAME }}
          password: ${{ secrets.DOCKER_PASSWORD }}

      - name: Build and Push Docker Image
        uses: docker/build-push-action@v6
        with:
          context: .
          push: true
          tags: your-dockerhub-username/myapp:latest
```

**Important:**

- Replace `your-dockerhub-username` with your Docker Hub username.
- Add `DOCKER_USERNAME` and `DOCKER_PASSWORD` as GitHub repository secrets.
- Never store passwords or access tokens directly in workflow files.
- Use a dedicated access token with minimum required permissions.

## 5. Docker Image Tagging in CI/CD

Image tags help identify different application versions.

Examples:

```bash
docker build -t myapp:v1 .
docker build -t myapp:v2 .
docker build -t myapp:latest .
```

In production, prefer immutable version tags such as:

```text
myapp:1.0.0
myapp:1.0.1
myapp:1.0.2
```

A commit SHA can also be used as an image tag to identify the exact source revision.

Avoid relying only on the `latest` tag for production deployments.

## 6. Docker with Azure Container Registry (ACR)

Azure Container Registry is Microsoft's managed private container registry service.

It stores Docker and other OCI-compatible container images.

Typical workflow:

1. Build Docker image.
2. Authenticate with Azure.
3. Authenticate with ACR.
4. Tag the image with the ACR login server.
5. Push the image to ACR.
6. Deploy the image to an Azure container service.

Example commands:

```bash
az login
```

```bash
az acr login --name <registry_name>
```

```bash
docker build -t myapp:v1 .
```

```bash
docker tag myapp:v1 <registry_name>.azurecr.io/myapp:v1
```

```bash
docker push <registry_name>.azurecr.io/myapp:v1
```

Use an appropriate Azure identity and role assignment. Avoid sharing registry credentials.

**Cost note:** Azure Container Registry and deployment resources may incur charges. Check the current pricing before creating resources and remove unused resources after practice.

## 7. Docker with Azure DevOps

Azure DevOps Pipelines can automate Docker image building and publishing.

Example YAML:

```yaml
trigger:
  - main

pool:
  vmImage: ubuntu-latest

steps:
  - checkout: self

  - task: Docker@2
    displayName: Build Docker Image
    inputs:
      command: build
      Dockerfile: '**/Dockerfile'
      repository: myapp
      tags: |
        $(Build.BuildId)

  - task: Docker@2
    displayName: Push Docker Image
    inputs:
      command: push
      containerRegistry: '<service-connection-name>'
      repository: myapp
      tags: |
        $(Build.BuildId)
```

**Important:**

- Configure a Docker Registry service connection in Azure DevOps.
- Replace the service connection placeholder with its actual name.
- Configure the correct Dockerfile path.
- Use appropriate permissions for the registry.

## 8. Docker CI/CD Best Practices

- Use versioned Docker image tags.
- Keep Dockerfiles optimized.
- Use trusted base images.
- Run automated application tests.
- Scan images for vulnerabilities.
- Store credentials in secure secret management.
- Use least-privilege registry permissions.
- Avoid committing secrets to Git.
- Promote tested images between environments.
- Maintain deployment and rollback procedures.

## 9. Docker CI/CD Interview Questions

**Q1. What is Docker CI/CD?**

It automates Docker image building, testing, publishing, and deployment.

**Q2. What is the role of Docker in a CI/CD pipeline?**

Docker packages applications and their dependencies into portable container images.

**Q3. What is a container registry?**

A container registry stores and distributes container images.

**Q4. What is Azure Container Registry?**

ACR is Azure's managed private container registry service.

**Q5. Why should we use image tags?**

Tags help identify application versions and support controlled deployments.

**Q6. How do GitHub Actions and Docker work together?**

GitHub Actions can automatically build, test, scan, and push Docker images when code changes.

**Q7. Why should secrets not be stored in Dockerfiles?**

Because secrets can become exposed through source code, image layers, or build history.

## 10. Practical Lab Roadmap

Later, complete these practical tasks:

1. Create a Dockerfile for a sample application.
2. Build a Docker image.
3. Create a GitHub Actions workflow.
4. Build the image automatically after a code push.
5. Configure GitHub repository secrets.
6. Push the image to Docker Hub.
7. Configure Azure Container Registry.
8. Build and push an image using Azure DevOps.
9. Deploy the published image to an Azure service.

---

## Summary

Docker is an important part of modern CI/CD pipelines. A DevOps Engineer should understand how to build, test, scan, tag, publish, and deploy container images using GitHub Actions and Azure DevOps.
