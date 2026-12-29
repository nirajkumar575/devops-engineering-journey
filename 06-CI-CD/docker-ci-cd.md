
# Docker CI/CD Integration with GitHub Actions

## 1. Introduction

Docker CI/CD Integration automates the process of building, testing, and publishing Docker Images.

GitHub Actions can automatically build and push Docker Images whenever developers push code to GitHub.

## 2. What is Docker CI/CD?

Docker CI/CD is an automated workflow that integrates Docker image building and publishing into a Continuous Integration and Continuous Delivery pipeline.

## 3. Docker CI/CD Workflow

1. Developer writes application code.
2. Developer pushes code to GitHub.
3. GitHub Actions workflow starts.
4. Docker Image is built.
5. Application tests can run.
6. Docker Image is pushed to Docker Hub or another registry.
7. The image becomes available for deployment.

## 4. GitHub Actions Docker Workflow

Create this file:

`.github/workflows/docker-build.yml`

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
      - name: Checkout Repository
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
          tags: USERNAME/myapp:latest
```

Replace `USERNAME` with your Docker Hub username.

**Important:** This example assumes the Dockerfile is in the repository root. Update `context` if your Dockerfile is in another directory.

## 5. GitHub Secrets

GitHub Secrets securely store sensitive information used by workflows.

Add these repository secrets:

| Secret Name | Purpose |
|---|---|
| DOCKER_USERNAME | Docker Hub username |
| DOCKER_PASSWORD | Docker Hub access token |

Prefer a Docker Hub access token with the minimum required permissions instead of your account password.

GitHub path:

Settings → Secrets and variables → Actions → New repository secret.

## 6. Important Docker CI/CD Concepts

### Docker Build
Creates a Docker Image from a Dockerfile.

### Docker Push
Uploads the image to a container registry.

### Docker Registry
Stores and distributes Docker Images.

### GitHub Actions
Automates CI/CD workflows directly from GitHub repositories.

## 7. Benefits of Docker CI/CD

- Automated image building.
- Faster software delivery.
- Consistent application packaging.
- Reduced manual errors.
- Version-controlled deployment artifacts.
- Integration with cloud platforms.

## 8. Docker CI/CD Interview Questions

**Q1. What is Docker CI/CD integration?**

It automates Docker image building and publishing through a CI/CD pipeline.

**Q2. What is GitHub Actions?**

GitHub Actions is a platform for automating workflows such as building, testing, and deploying applications.

**Q3. What is Docker Buildx?**

Docker Buildx is an extended build tool that provides advanced Docker image-building capabilities.

**Q4. Why do we use GitHub Secrets?**

To store sensitive information securely without hardcoding credentials in workflow files.

**Q5. What is the purpose of docker/login-action?**

It authenticates the GitHub Actions workflow with a container registry.

**Q6. What is the purpose of docker/build-push-action?**

It builds Docker Images and can push them to a container registry.

## 9. Practical Lab

Practical implementation will be covered later:

- Create a Docker Hub repository.
- Configure GitHub repository secrets.
- Create a Dockerfile.
- Create a GitHub Actions workflow.
- Automatically build Docker Images.
- Push images to Docker Hub.
- Verify the published image.
