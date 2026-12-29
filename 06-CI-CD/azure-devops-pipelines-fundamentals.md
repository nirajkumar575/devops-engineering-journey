# Azure DevOps Pipelines Fundamentals

## 1. What Is Azure DevOps?

Azure DevOps is a Microsoft platform that provides tools for software development, collaboration, project management, and CI/CD automation.

It helps development and operations teams plan, build, test, and deploy applications.

## 2. What Is Azure Pipelines?

Azure Pipelines is a CI/CD service in Azure DevOps.

It automates:
- Application building.
- Automated testing.
- Artifact generation.
- Application deployment.
- Release workflows.

## 3. What Is a Pipeline?

A pipeline is an automated sequence of steps that builds, tests, and deploys an application.

A typical pipeline workflow:

```text
Developer
    |
    v
Azure Repos / GitHub
    |
    v
Azure Pipeline
    |
    v
Build Application
    |
    v
Run Tests
    |
    v
Publish Artifacts
    |
    v
Deploy Application
```

## 4. YAML Pipelines

Azure Pipelines supports YAML files to define pipeline configuration as code.

The default YAML file name is commonly:

`azure-pipelines.yml`

Example:

```yaml
trigger:
  - main

pool:
  vmImage: ubuntu-latest

steps:
  - script: echo "Hello from Azure Pipelines"
    displayName: 'Run Hello Command'
```

This pipeline runs when code is pushed to the `main` branch.

## 5. Important Azure Pipeline Components

### Pipeline

Defines the complete CI/CD workflow.

### Agent

An agent is a machine that runs pipeline jobs and tasks.

Types of agents:

- Microsoft-hosted agents.
- Self-hosted agents.

### Stage

A stage represents a logical phase of a pipeline, such as Build, Test, or Deploy.

### Job

A job is a collection of steps executed by an agent.

### Step

A step is an individual operation inside a job.

### Task

A task is a reusable unit of pipeline functionality, such as building an application or publishing an artifact.

## 6. Microsoft-Hosted vs Self-Hosted Agents

| Feature | Microsoft-Hosted | Self-Hosted |
|---|---|---|
| Infrastructure | Managed by Microsoft | Managed by organization |
| Maintenance | Microsoft manages the agent | Organization manages the agent |
| Setup | Easier to start | Requires configuration |
| Customization | Limited to available environments | More control |
| Usage | General CI/CD workloads | Custom or specialized workloads |

## 7. .NET Build Pipeline Example

Example YAML pipeline for a .NET application:

```yaml
trigger:
  - main

pool:
  vmImage: ubuntu-latest

steps:
  - task: UseDotNet@2
    displayName: 'Install .NET SDK'
    inputs:
      packageType: sdk
      version: '8.x'

  - script: dotnet restore
    displayName: 'Restore Dependencies'

  - script: dotnet build --configuration Release --no-restore
    displayName: 'Build Application'

  - script: dotnet test --configuration Release
    displayName: 'Run Tests'
```

**Important:** The SDK version must match the application's target framework and build requirements.

## 8. Azure Pipeline Triggers

Triggers define when a pipeline should execute.

Common trigger types:

- CI trigger: runs when code is pushed.
- Pull request trigger: validates proposed code changes.
- Scheduled trigger: runs at configured times.
- Manual trigger: starts when a user runs the pipeline.

Example:

```yaml
trigger:
  branches:
    include:
      - main
      - develop
```

## 9. Azure Pipeline Artifacts

Artifacts are files produced by a pipeline that can be stored and used in later stages or deployment jobs.

Example:

```yaml
steps:
  - script: dotnet publish -c Release -o $(Build.ArtifactStagingDirectory)
    displayName: 'Publish Application'

  - task: PublishPipelineArtifact@1
    inputs:
      targetPath: '$(Build.ArtifactStagingDirectory)'
      artifact: 'drop'
      publishLocation: 'pipeline'
```

Artifacts help separate the build process from the deployment process.

## 10. Important Azure Pipeline Variables

| Variable | Purpose |
|---|---|
| `$(Build.BuildId)` | Unique build ID |
| `$(Build.SourceBranch)` | Source branch reference |
| `$(Build.SourcesDirectory)` | Source code directory |
| `$(Build.ArtifactStagingDirectory)` | Artifact staging directory |
| `$(Agent.Name)` | Agent name |

## 11. Best Practices

- Store pipeline YAML in source control.
- Use separate stages for build, test, and deployment.
- Run automated tests before deployment.
- Store secrets securely.
- Use service connections with least privilege.
- Keep pipeline tasks and dependencies updated.
- Publish artifacts for deployment.
- Review pipeline logs when failures occur.

## 12. Interview Questions

**Q1. What is Azure Pipelines?**

Azure Pipelines is a CI/CD service used to automate application building, testing, and deployment.

**Q2. What is an Azure Pipeline agent?**

An agent is a machine that executes pipeline jobs.

**Q3. What is the difference between a stage and a job?**

A stage represents a major phase of a pipeline, while a job is a group of steps executed together.

**Q4. What is a YAML pipeline?**

A pipeline defined through a YAML configuration file stored in source control.

**Q5. What is a Microsoft-hosted agent?**

An agent environment managed by Microsoft for executing pipeline jobs.

**Q6. What is a self-hosted agent?**

An agent installed and maintained by an organization on its own infrastructure.

**Q7. What is a pipeline artifact?**

An output generated by a pipeline and stored for later use.

## 13. Practical Lab Roadmap

Later, practice these tasks:

1. Create an Azure DevOps organization and project.
2. Connect a GitHub repository.
3. Create an Azure Pipeline.
4. Configure a Microsoft-hosted agent.
5. Create a YAML pipeline.
6. Build a .NET application.
7. Execute automated tests.
8. Publish pipeline artifacts.
9. Investigate pipeline execution logs.

---

## Summary

Azure Pipelines automates the software delivery process.

A DevOps Engineer should understand YAML pipelines, agents, stages, jobs, tasks, triggers, artifacts, and automated testing.
