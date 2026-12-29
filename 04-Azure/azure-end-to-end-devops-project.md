# End-to-End Azure DevOps Project

## 1. Project Overview

This project demonstrates how a DevOps Engineer can automate application deployment on Microsoft Azure.

We will use:

- GitHub for source code management.
- ASP.NET Core for the application.
- Docker for containerization.
- Azure Container Registry (ACR) for storing Docker images.
- Azure Container Apps for application hosting.
- Terraform for Infrastructure as Code.
- Azure DevOps or GitHub Actions for CI/CD.
- Azure Monitor for monitoring.

## 2. Project Architecture

```text
Developer
    |
    v
GitHub Repository
    |
    v
CI/CD Pipeline
    |
    +----------------------+
    |                      |
    v                      v
Terraform              Docker Build
    |                      |
    v                      v
Azure Infrastructure   Container Image
                           |
                           v
                    Azure Container Registry
                           |
                           v
                    Azure Container Apps
                           |
                           v
                    Running Application
                           |
                           v
                     Azure Monitor
```

## 3. Project Folder Structure

```text
azure-end-to-end-devops/
│
├── README.md
│
├── application/
│   ├── Dockerfile
│   ├── Program.cs
│   └── application files
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── providers.tf
│
├── pipelines/
│   └── azure-pipelines.yml
│
└── docs/
    ├── architecture.md
    ├── deployment.md
    └── troubleshooting.md
```

## 4. Technology Stack

| Technology | Purpose |
|---|---|
| Git | Version control |
| GitHub | Source code hosting |
| ASP.NET Core | Backend application |
| Docker | Application containerization |
| Terraform | Infrastructure automation |
| Azure Container Registry | Docker image storage |
| Azure Container Apps | Container hosting |
| Azure DevOps | CI/CD automation |
| Azure Monitor | Application monitoring |

## 5. Application Development

We will use a simple ASP.NET Core application.

The application should:

- Start successfully.
- Respond to HTTP requests.
- Expose a health endpoint.
- Run inside a Docker container.

Example health endpoint:

```csharp
app.MapGet("/health", () =>
{
    return Results.Ok(new
    {
        status = "Healthy",
        application = "Azure DevOps Demo"
    });
});
```

The health endpoint helps verify whether the application is responding.

## 6. Docker Containerization

Docker packages the application and its dependencies into a container image.

Example Dockerfile for an ASP.NET Core application:

```dockerfile
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

WORKDIR /src

COPY . .

RUN dotnet publish -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:8.0

WORKDIR /app

COPY --from=build /app/publish .

EXPOSE 8080

ENV ASPNETCORE_HTTP_PORTS=8080

ENTRYPOINT ["dotnet", "YourApplication.dll"]
```

Replace `YourApplication.dll` with the actual published application DLL name.

The .NET SDK and runtime versions should match the application's target framework.

## 7. Terraform Infrastructure

Terraform will create and manage Azure infrastructure.

Resources may include:

- Resource Group.
- Azure Container Registry.
- Container Apps Environment.
- Azure Container App.
- Log Analytics Workspace.

Example Terraform resource:

```hcl
resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
```

Use separate Terraform files for providers, variables, resources, and outputs.

Store Terraform state securely in an Azure Storage backend.

## 8. Container Registry

Azure Container Registry stores application container images.

Example image naming:

```text
myregistry.azurecr.io/devops-demo:v1
```

A typical image workflow:

```text
Application Source
       |
       v
Docker Build
       |
       v
Container Image
       |
       v
Azure Container Registry
       |
       v
Container Apps Deployment
```

Use an appropriate registry authentication method, such as managed identity, where supported.

## 9. CI/CD Pipeline

The CI/CD pipeline automates application build, testing, image publishing, and deployment.

Example pipeline stages:

```text
Source
  |
  v
Build
  |
  v
Test
  |
  v
Docker Build
  |
  v
Push Image to ACR
  |
  v
Deploy to Azure Container Apps
  |
  v
Health Check
```

A production pipeline should also include security checks, approvals, and deployment verification.

## 10. Example Azure DevOps Pipeline Structure

A simplified YAML example:

```yaml
trigger:
  - main

pool:
  vmImage: ubuntu-latest

stages:
  - stage: Build
    jobs:
      - job: BuildApplication
        steps:
          - script: dotnet build -c Release
            displayName: Build application

          - script: dotnet test
            displayName: Run tests
```

This example demonstrates the application build and test stage only.

Additional stages will handle infrastructure deployment, Docker image publishing, and application deployment.

## 11. Deployment Strategy

We will follow this deployment sequence:

1. Create Azure infrastructure using Terraform.
2. Build the ASP.NET Core application.
3. Run automated tests.
4. Build the Docker image.
5. Push the image to ACR.
6. Deploy the image to Azure Container Apps.
7. Verify the health endpoint.
8. Monitor application logs and metrics.

Infrastructure deployment and application deployment should be separated logically.

## 12. Monitoring and Troubleshooting

Azure Monitor and Log Analytics can help investigate:

- Application startup failures.
- Container crashes.
- HTTP errors.
- High response times.
- Resource utilization.
- Deployment failures.

Useful troubleshooting checks:

| Problem | What to Check |
|---|---|
| Container fails to start | Container logs and startup command |
| Image pull fails | ACR permissions and image name |
| Application unavailable | Ingress and target port |
| Pipeline authentication fails | Service connection and RBAC |
| Terraform deployment fails | State, provider and permissions |
| Health check fails | Application endpoint and port |

## 13. Security Best Practices

1. Use Workload Identity Federation for supported CI/CD authentication.
2. Avoid hardcoded credentials.
3. Store secrets in Azure Key Vault where required.
4. Use managed identity for supported Azure service communication.
5. Restrict ACR access.
6. Scan container images for vulnerabilities.
7. Use HTTPS.
8. Apply least-privilege permissions.
9. Protect production deployment approvals.
10. Never commit Terraform state or secrets to GitHub.

## 14. Production Readiness Checklist

- [ ] Application builds successfully.
- [ ] Automated tests pass.
- [ ] Docker image builds successfully.
- [ ] Infrastructure is managed through Terraform.
- [ ] Terraform state is stored securely.
- [ ] ACR authentication is configured.
- [ ] Application deployment succeeds.
- [ ] Health endpoint returns success.
- [ ] Application logs are available.
- [ ] Monitoring and alerts are configured.
- [ ] Production permissions are restricted.
- [ ] Cost monitoring is enabled.

## 15. DevOps Interview Questions

**Q1. What is an end-to-end DevOps project?**

It is a project that automates the complete software delivery process, from source code to production deployment and monitoring.

**Q2. Why use Docker?**

Docker packages an application and its dependencies into a portable container image.

**Q3. What is Azure Container Registry?**

ACR is a managed Azure service for storing and managing container images.

**Q4. What is Azure Container Apps?**

It is a managed Azure service for running containerized applications without managing the underlying Kubernetes infrastructure directly.

**Q5. Why use Terraform?**

Terraform automates infrastructure provisioning using declarative configuration files.

**Q6. What is CI/CD?**

Continuous Integration and Continuous Delivery or Deployment automate building, testing, and releasing software.

**Q7. Why use a health endpoint?**

It helps verify whether an application is running and responding correctly.

**Q8. How do you secure a CI/CD pipeline?**

Use secure authentication, least-privilege permissions, secret management, approvals, and protected repositories.

**Q9. What is the purpose of Azure Monitor?**

It collects monitoring data and helps analyze the health and performance of Azure resources and applications.

**Q10. How would you troubleshoot a failed container deployment?**

Check the deployment status, container logs, image availability, registry permissions, ingress settings, and application configuration.

## 16. Cost Management

This project can create billable Azure resources.

Before deployment:

1. Review Azure pricing for each service.
2. Check your subscription and regional availability.
3. Start with small workloads.
4. Configure budgets and alerts.
5. Avoid unnecessary replicas and high-capacity tiers.
6. Delete unused resources after practice.
7. Verify that all billable resources have been removed.

A budget alert does not automatically stop resource charges.

## 17. Final Learning Outcome

After completing this project, you should be able to explain and demonstrate:

- GitHub source code management.
- ASP.NET Core build and testing.
- Docker containerization.
- Terraform infrastructure provisioning.
- Azure Container Registry.
- Azure Container Apps deployment.
- CI/CD pipeline automation.
- Application monitoring.
- Production security practices.

This project can become an important practical portfolio project for Azure DevOps Engineer and Cloud DevOps Engineer roles.
