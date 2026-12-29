# Azure CI/CD with GitHub Actions

## 1. Introduction

CI/CD is an important part of DevOps engineering.

It automates the process of building, testing, and deploying applications.

GitHub Actions can be used to automate application deployment to Microsoft Azure.

## 2. What is CI/CD?

CI/CD stands for:

- CI – Continuous Integration
- CD – Continuous Delivery or Continuous Deployment

### Continuous Integration (CI)

Developers frequently push code changes to a shared repository.

An automated pipeline can:
- Build the application.
- Run automated tests.
- Check code quality.
- Detect build failures.

### Continuous Delivery

Code is automatically prepared for release, but production deployment may require manual approval.

### Continuous Deployment

Successfully tested changes are automatically deployed to production without a manual release approval.

## 3. What is GitHub Actions?

GitHub Actions is an automation and CI/CD platform built into GitHub.

It allows developers to automate workflows directly from a GitHub repository.

Common use cases:

- Build .NET applications.
- Run automated tests.
- Build Docker images.
- Push images to Azure Container Registry.
- Deploy applications to Azure App Service.
- Automate infrastructure workflows.

## 4. CI/CD Architecture

```text
Developer
    |
    |
Git Push
    |
    |
GitHub Repository
    |
    |
GitHub Actions Workflow
    |
    |
Build Application
    |
    |
Run Automated Tests
    |
    |
Deploy to Azure
    |
    |
Azure App Service
    |
    |
Live Application
```

## 5. Important GitHub Actions Components

| Component | Purpose |
|---|---|
| Workflow | Automated process defined in a YAML file |
| Event | Trigger that starts a workflow |
| Job | Collection of steps executed on a runner |
| Step | Individual task inside a job |
| Runner | Machine that executes workflow jobs |
| Action | Reusable automation component |
| Secret | Securely stores sensitive values |
| Artifact | Stores files produced by a workflow |

## 6. Workflow File Location

GitHub Actions workflows are stored inside:

```text
.github/workflows/
```

Example:

```text
my-project/
│
├── src/
├── tests/
│
└── .github/
    └── workflows/
        └── azure-deploy.yml
```

## 7. CI Pipeline for a .NET Application

Create this file:

`.github/workflows/dotnet-ci.yml`

Example:

```yaml
name: .NET CI Pipeline

on:
  push:
    branches:
      - main
  pull_request:
    branches:
      - main

jobs:
  build-and-test:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout Repository
        uses: actions/checkout@v4

      - name: Setup .NET
        uses: actions/setup-dotnet@v4
        with:
          dotnet-version: '8.0.x'

      - name: Restore Dependencies
        run: dotnet restore

      - name: Build Application
        run: dotnet build --configuration Release --no-restore

      - name: Run Tests
        run: dotnet test --configuration Release --no-build
```

**Important:** This example assumes the solution or project files are in the repository root. If they are in a subfolder, adjust the commands or working directory.

## 8. What Happens in This Pipeline?

| Step | Explanation |
|---|---|
| Checkout Repository | Downloads repository code to the runner |
| Setup .NET | Installs the required .NET SDK |
| Restore Dependencies | Downloads NuGet dependencies |
| Build Application | Compiles the application |
| Run Tests | Executes automated tests |

If a step fails, subsequent steps in that job normally do not run.

## 9. Authentication with Azure

GitHub Actions needs permission to deploy applications to Azure.

A recommended approach is:

**OpenID Connect (OIDC) with Microsoft Entra ID.**

Benefits:

- Avoids storing long-lived Azure passwords.
- Uses short-lived authentication tokens.
- Supports controlled identity permissions.
- Improves security of CI/CD pipelines.

Other deployment approaches may use publish profiles, but OIDC is generally preferred for secure cloud authentication.

## 10. Azure Deployment Workflow

Example workflow for deploying a .NET application to Azure App Service using OIDC:

Create:

`.github/workflows/azure-deploy.yml`

```yaml
name: Deploy .NET App to Azure

on:
  push:
    branches:
      - main

permissions:
  contents: read
  id-token: write

env:
  AZURE_WEBAPP_NAME: your-webapp-name
  DOTNET_VERSION: '8.0.x'
  PROJECT_PATH: './YourProject/YourProject.csproj'

jobs:
  build-and-deploy:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout Repository
        uses: actions/checkout@v4

      - name: Setup .NET
        uses: actions/setup-dotnet@v4
        with:
          dotnet-version: ${{ env.DOTNET_VERSION }}

      - name: Restore Dependencies
        run: dotnet restore ${{ env.PROJECT_PATH }}

      - name: Build Application
        run: dotnet publish ${{ env.PROJECT_PATH }} -c Release -o ./publish

      - name: Login to Azure
        uses: azure/login@v2
        with:
          client-id: ${{ secrets.AZURE_CLIENT_ID }}
          tenant-id: ${{ secrets.AZURE_TENANT_ID }}
          subscription-id: ${{ secrets.AZURE_SUBSCRIPTION_ID }}

      - name: Deploy to Azure App Service
        uses: azure/webapps-deploy@v3
        with:
          app-name: ${{ env.AZURE_WEBAPP_NAME }}
          package: ./publish
```

Replace:
- `your-webapp-name` with your Azure Web App name.
- `PROJECT_PATH` with the actual project file path.

Configure the GitHub repository secrets:

| Secret | Meaning |
|---|---|
| AZURE_CLIENT_ID | Microsoft Entra application or identity client ID |
| AZURE_TENANT_ID | Microsoft Entra tenant ID |
| AZURE_SUBSCRIPTION_ID | Azure subscription ID |

**Important:** Before this workflow can authenticate, configure a Microsoft Entra application or supported identity, establish its federated identity credential for the GitHub repository and branch, and assign the required Azure deployment permissions.

The GitHub workflow alone does not create this identity configuration.

## 11. GitHub Secrets

GitHub Secrets securely stores sensitive values used by workflows.

Examples:

- API keys
- Deployment credentials
- Client IDs
- Database passwords

Never hardcode passwords or access tokens inside workflow YAML files.

Use:

```yaml
${{ secrets.SECRET_NAME }}
```

## 12. CI/CD Best Practices

1. Run automated tests before deployment.
2. Use OIDC for Azure authentication.
3. Store sensitive values in GitHub Secrets or an appropriate secret-management service.
4. Use separate staging and production environments.
5. Protect production deployments with approvals.
6. Use least-privilege permissions.
7. Pin third-party actions to reviewed versions or commit SHAs.
8. Monitor workflow execution logs.
9. Keep deployment configuration outside application code where appropriate.
10. Use rollback strategies for failed releases.

## 13. Common Troubleshooting

| Problem | Possible Cause |
|---|---|
| Workflow not triggered | Incorrect event or branch |
| Build failed | Compilation error or missing dependency |
| Test failed | Application test failure |
| Azure login failed | Incorrect OIDC configuration |
| Permission denied | Insufficient Azure role assignment |
| Deployment failed | Incorrect app name or deployment configuration |
| Application unavailable | Runtime or application startup problem |

## 14. Interview Questions and Answers

**Q1. What is CI/CD?**

CI/CD automates application integration, testing, and delivery or deployment.

**Q2. What is GitHub Actions?**

GitHub Actions is a workflow automation and CI/CD platform integrated with GitHub.

**Q3. What is a GitHub Actions workflow?**

A workflow is an automated process defined in a YAML file.

**Q4. What is a GitHub Actions runner?**

A runner is the machine that executes workflow jobs.

**Q5. What is OIDC?**

OpenID Connect is an authentication protocol that allows GitHub Actions to obtain short-lived credentials for Azure without storing long-lived client secrets.

**Q6. What is the difference between Continuous Delivery and Continuous Deployment?**

Continuous Delivery prepares changes for release, often with manual production approval. Continuous Deployment automatically releases successful changes to production.

**Q7. Where are GitHub Actions workflow files stored?**

Inside the `.github/workflows/` directory.

**Q8. How can you deploy a .NET application to Azure?**

Build and test the application in GitHub Actions, authenticate to Azure, and deploy the published output to Azure App Service.

## 15. Practical Lab (Future)

We will build a complete CI/CD pipeline using an ASP.NET Core application.

1. Connect a GitHub repository.
2. Create a GitHub Actions workflow.
3. Configure .NET SDK.
4. Restore NuGet packages.
5. Build the application.
6. Run automated tests.
7. Configure Azure OIDC authentication.
8. Deploy to Azure App Service.
9. Verify the live application.
10. Configure a staging and production release process.

## 16. Summary

- CI/CD automates application delivery.
- GitHub Actions executes automated workflows.
- YAML files define pipeline configuration.
- CI pipelines build and test applications.
- OIDC provides secure Azure authentication.
- Azure App Service hosts deployed applications.

**DevOps Engineer Tip:** A strong practical project is to build an ASP.NET Core application and deploy it to Azure App Service automatically whenever code is pushed to the main branch.
