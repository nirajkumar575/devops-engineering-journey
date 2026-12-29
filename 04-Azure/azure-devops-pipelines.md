# Azure DevOps Pipelines

## 1. What is Azure DevOps?

Azure DevOps is Microsoft's platform for planning, developing, testing, and delivering software.

It provides tools for the complete software development lifecycle.

Main services:

| Service | Purpose |
|---|---|
| Azure Boards | Work tracking and project management |
| Azure Repos | Git repositories and source control |
| Azure Pipelines | Build, test, and deployment automation |
| Azure Test Plans | Manual and exploratory testing |
| Azure Artifacts | Package and artifact management |

## 2. What is CI/CD?

CI/CD stands for Continuous Integration and Continuous Delivery or Continuous Deployment.

### Continuous Integration (CI)

CI automatically builds and tests application code whenever developers make changes.

Example:

```text
Developer
    |
    v
Git Push
    |
    v
Build Application
    |
    v
Run Automated Tests
    |
    v
Build Validation
```

### Continuous Delivery

Continuous Delivery keeps the application ready for release. Deployment to production usually requires approval or another release decision.

### Continuous Deployment

Continuous Deployment automatically releases successfully validated changes to production.

## 3. What is Azure Pipelines?

Azure Pipelines is a CI/CD service in Azure DevOps.

It automates:

- Application builds
- Unit tests
- Code validation
- Docker image builds
- Artifact publishing
- Application deployments
- Infrastructure deployments

It supports different programming languages and platforms, including .NET, Java, Node.js, Python, and containerized applications.

## 4. Azure Pipeline Architecture

```text
Developer
    |
    v
Azure Repos / GitHub
    |
    v
Azure Pipeline Trigger
    |
    v
Build Stage
    |
    v
Test Stage
    |
    v
Publish Artifact
    |
    v
Deployment Stage
    |
    v
Azure App Service
```

## 5. Important Pipeline Concepts

| Concept | Meaning |
|---|---|
| Pipeline | Automated workflow |
| Agent | Machine that runs pipeline jobs |
| Stage | Logical phase of a pipeline |
| Job | Collection of steps executed by an agent |
| Step | Individual task or script |
| Task | Reusable unit of pipeline work |
| Trigger | Event that starts a pipeline |
| Artifact | Output produced by a build |

## 6. What is an Agent?

An agent runs the steps defined in a pipeline.

Two common types:

### Microsoft-hosted Agent

- Managed by Microsoft.
- Provides a fresh agent environment for each job.
- Requires no personal VM management.
- Availability and included usage depend on the organization's plan.

### Self-hosted Agent

- Runs on infrastructure managed by your organization.
- Can use custom software and tools.
- Requires maintenance, security updates, and monitoring.

## 7. What is a YAML Pipeline?

Azure Pipelines supports YAML-based pipeline definitions.

YAML is a human-readable configuration format.

Example:

```yaml
trigger:
  - main

pool:
  vmImage: 'ubuntu-latest'

steps:
  - script: echo "Hello from Azure Pipelines"
    displayName: 'Run Hello Command'
```

This pipeline:

1. Runs when code is pushed to the main branch.
2. Uses a Microsoft-hosted Ubuntu agent.
3. Executes a shell command.

## 8. .NET Build and Test Pipeline

A basic pipeline for a .NET application:

```yaml
trigger:
  - main

pool:
  vmImage: 'ubuntu-latest'

steps:
  - task: UseDotNet@2
    displayName: 'Install .NET SDK'
    inputs:
      packageType: 'sdk'
      version: '8.x'

  - script: dotnet restore
    displayName: 'Restore Dependencies'

  - script: dotnet build --configuration Release --no-restore
    displayName: 'Build Application'

  - script: dotnet test --configuration Release --no-build
    displayName: 'Run Tests'
```

This pipeline performs:

- SDK installation
- Dependency restoration
- Application compilation
- Automated test execution

Use an SDK version compatible with your application.

## 9. Pipeline Stages

A pipeline can be divided into multiple stages.

Example:

```yaml
trigger:
  - main

pool:
  vmImage: 'ubuntu-latest'

stages:
  - stage: Build
    jobs:
      - job: BuildApplication
        steps:
          - script: dotnet build
            displayName: 'Build Application'

  - stage: Test
    dependsOn: Build
    jobs:
      - job: RunTests
        steps:
          - script: dotnet test
            displayName: 'Run Tests'
```

The Test stage runs after the Build stage succeeds.

## 10. Pipeline Triggers

Triggers determine when a pipeline starts.

Common triggers:

| Trigger | Purpose |
|---|---|
| CI Trigger | Runs after source code changes |
| Pull Request Trigger | Validates pull requests |
| Scheduled Trigger | Runs at specified times |
| Manual Trigger | Started manually |

Example branch trigger:

```yaml
trigger:
  branches:
    include:
      - main
      - develop
```

## 11. Build Artifacts

An artifact is a file or collection of files produced by a pipeline.

Examples:

- .NET publish output
- ZIP deployment package
- Test reports
- Docker-related build outputs

Example:

```yaml
steps:
  - script: dotnet publish -c Release -o $(Build.ArtifactStagingDirectory)
    displayName: 'Publish .NET Application'

  - task: PublishBuildArtifacts@1
    displayName: 'Publish Build Artifact'
    inputs:
      PathtoPublish: '$(Build.ArtifactStagingDirectory)'
      ArtifactName: 'drop'
      publishLocation: 'Container'
```

## 12. Variables and Secrets

Pipeline variables store reusable configuration values.

Example:

```yaml
variables:
  buildConfiguration: 'Release'

steps:
  - script: dotnet build --configuration $(buildConfiguration)
```

Never hardcode passwords, API keys, or database credentials in YAML files.

Use:

- Secret pipeline variables
- Azure Key Vault integration
- Secure files where appropriate
- Workload Identity Federation when supported

## 13. Environments and Approvals

Azure DevOps Environments represent deployment targets such as Development, Testing, and Production.

Approvals and checks can control when a deployment is allowed to proceed.

Example:

```text
Build
  |
  v
Test
  |
  v
Development
  |
  v
Production Approval
  |
  v
Production Deployment
```

Production approval helps prevent accidental releases.

## 14. Azure DevOps vs GitHub Actions

| Feature | Azure Pipelines | GitHub Actions |
|---|---|---|
| Platform | Azure DevOps | GitHub |
| Workflow format | YAML | YAML |
| CI/CD | Yes | Yes |
| Repository integration | Azure Repos and GitHub | GitHub |
| Microsoft-hosted runners | Yes | Yes |
| Deployment environments | Yes | Yes |

Both platforms are widely used for CI/CD automation.

## 15. Azure CLI and Azure DevOps CLI

Azure CLI is used to manage Azure resources.

Azure DevOps CLI extension provides commands for supported Azure DevOps operations.

Install the extension:

```bash
az extension add --name azure-devops
```

Set organization:

```bash
az devops configure \
  --defaults organization=https://dev.azure.com/ORGANIZATION
```

Set project:

```bash
az devops configure \
  --defaults project=PROJECT_NAME
```

List projects:

```bash
az devops project list --output table
```

Replace the example organization and project values with your actual details.

## 16. DevOps Real-World Use Case

Imagine a company maintains an ASP.NET Core application.

The developer pushes code to GitHub.

The CI/CD pipeline:

1. Checks out source code.
2. Installs the required .NET SDK.
3. Restores NuGet packages.
4. Builds the application.
5. Runs automated tests.
6. Publishes the application.
7. Deploys it to Azure App Service.
8. Performs deployment verification.

This reduces manual deployment work and makes releases more consistent.

## 17. Best Practices

- Store pipeline definitions in source control.
- Use separate stages for build, test, and deployment.
- Run automated tests before deployment.
- Never store credentials in source code.
- Use least-privilege service connections.
- Protect production environments with approvals.
- Use reusable YAML templates.
- Monitor pipeline failures.
- Keep build agents and dependencies updated.
- Use deployment strategies appropriate to the application.

## 18. Common Pipeline Problems

| Problem | Possible Reason |
|---|---|
| Pipeline does not start | Incorrect trigger configuration |
| Build fails | Compilation or dependency error |
| Tests fail | Application test failure |
| Agent cannot find SDK | SDK not installed or wrong version |
| Deployment fails | Incorrect service connection or permissions |
| Artifact missing | Publishing configuration issue |
| Azure login fails | Invalid or expired authentication configuration |

## 19. Interview Questions and Answers

**Q1. What is Azure DevOps?**

Azure DevOps is Microsoft's platform for software planning, source control, CI/CD, testing, and package management.

**Q2. What is Azure Pipelines?**

It is a CI/CD service that automates application builds, tests, and deployments.

**Q3. What is CI?**

Continuous Integration automatically builds and tests code changes.

**Q4. What is CD?**

Continuous Delivery or Continuous Deployment automates the process of preparing or releasing application changes.

**Q5. What is a Pipeline Agent?**

An agent is a machine that executes pipeline jobs and steps.

**Q6. What is a YAML Pipeline?**

It is a pipeline defined using YAML configuration stored in source control.

**Q7. What is a Build Artifact?**

It is the output generated by a build process, such as a published application package.

**Q8. What is a Self-hosted Agent?**

It is an agent running on infrastructure managed by the organization.

**Q9. Why are pipeline secrets important?**

They protect sensitive information such as passwords, tokens, and API keys.

**Q10. What is a Deployment Approval?**

It is a control that requires authorization before a deployment proceeds.

## 20. Future Practical Lab

In a future lab, we will:

1. Create or inspect an Azure DevOps organization and project.
2. Connect a GitHub repository.
3. Create an Azure Pipeline.
4. Build an ASP.NET Core application.
5. Run automated tests.
6. Publish build artifacts.
7. Understand secure authentication to Azure.
8. Deploy the application to Azure App Service.

**Cost Warning:** Azure Pipelines usage limits and charges depend on the organization, agent type, and parallel job configuration. Azure App Service and other deployment resources may also incur charges. Check current pricing before running practical labs.

## Conclusion

Azure Pipelines is an important CI/CD service for automating software delivery.

A DevOps Engineer should understand YAML pipelines, agents, stages, jobs, triggers, artifacts, secrets, approvals, and deployment strategies.
