# Terraform CI/CD with Azure DevOps

## 1. Introduction

Azure DevOps is a platform that provides tools for software development, collaboration, and CI/CD automation.

Terraform can be integrated with Azure DevOps Pipelines to automate Azure infrastructure deployment.

DevOps Engineers use this integration to:

- Automate Terraform initialization.
- Validate infrastructure configuration.
- Generate Terraform plans.
- Perform security scans.
- Deploy infrastructure.
- Manage infrastructure changes through Git.

## 2. What is Azure DevOps?

Azure DevOps provides services for managing software development and delivery.

Important services include:

| Service | Purpose |
|---|---|
| Azure Boards | Work tracking and project management |
| Azure Repos | Git repository hosting |
| Azure Pipelines | CI/CD automation |
| Azure Test Plans | Test management |
| Azure Artifacts | Package management |

Terraform CI/CD primarily uses Azure Repos and Azure Pipelines.

## 3. What is Azure Pipelines?

Azure Pipelines is a CI/CD service that automates building, testing, and deploying applications and infrastructure.

It supports YAML-based pipeline configuration.

Pipeline files are commonly stored in the repository:

```text
azure-pipelines.yml
```

## 4. Terraform CI/CD Architecture

A typical Terraform pipeline follows this process:

```text
Developer
    |
    v
Azure Repos / GitHub
    |
    v
Azure Pipelines
    |
    v
Terraform Installation
    |
    v
Terraform Init
    |
    v
Terraform Format
    |
    v
Terraform Validate
    |
    v
Security Scan
    |
    v
Terraform Plan
    |
    v
Approval
    |
    v
Terraform Apply
    |
    v
Azure Infrastructure
```

## 5. Prerequisites

Before creating a Terraform pipeline, you need:

- Azure DevOps organization.
- Azure DevOps project.
- Git repository.
- Terraform configuration files.
- Azure subscription.
- Azure Storage Account for remote state.
- Azure Resource Manager service connection.
- Appropriate Azure RBAC permissions.

For production, use secure identity-based authentication such as Workload Identity Federation wherever supported.

## 6. Create Azure DevOps Project

Follow these steps:

1. Open Azure DevOps.
2. Create an organization if required.
3. Create a new project.
4. Open Repos.
5. Import or upload your Terraform repository.
6. Open Pipelines.
7. Create a new pipeline.

Repository structure:

```text
terraform-project/
│
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
├── backend.tf
└── azure-pipelines.yml
```

## 7. Configure Azure Service Connection

An Azure service connection allows Azure Pipelines to authenticate with Azure.

Steps:

1. Open Project Settings.
2. Select Service Connections.
3. Select New Service Connection.
4. Choose Azure Resource Manager.
5. Select an appropriate authentication method.
6. Configure the Azure subscription and identity.
7. Grant the connection only the permissions required.

Prefer Workload Identity Federation instead of long-lived client secrets when available.

Do not grant unrestricted access to every pipeline unless necessary.

## 8. Install Terraform in Azure Pipelines

Azure Pipelines agents may not have the required Terraform version installed.

A common approach is to use a Terraform installer task.

Example:

```yaml
- task: TerraformInstaller@1
  displayName: Install Terraform
  inputs:
    terraformVersion: '1.9.8'
```

The task must be available through an installed Azure DevOps extension that provides it.

Alternatively, install Terraform using a controlled script or approved agent image.

Always use a Terraform version compatible with your project and provider requirements.

## 9. Create Terraform Pipeline YAML

Create a file:

```text
azure-pipelines.yml
```

Example pipeline:

```yaml
trigger:
  branches:
    include:
      - main

pool:
  vmImage: ubuntu-latest

variables:
  terraformVersion: '1.9.8'

stages:
  - stage: Validate
    displayName: Terraform Validation

    jobs:
      - job: ValidateTerraform
        steps:
          - checkout: self

          - task: TerraformInstaller@1
            displayName: Install Terraform
            inputs:
              terraformVersion: $(terraformVersion)

          - script: terraform init -backend=false
            displayName: Terraform Init

          - script: terraform fmt -check -recursive
            displayName: Terraform Format

          - script: terraform validate
            displayName: Terraform Validate
```

This stage initializes Terraform without configuring the remote backend, checks formatting, and validates the configuration.

## 10. Configure Terraform Plan

The Plan stage previews infrastructure changes.

Example:

```yaml
- stage: Plan
  displayName: Terraform Plan
  dependsOn: Validate

  jobs:
    - job: TerraformPlan
      steps:
        - checkout: self

        - task: TerraformInstaller@1
          inputs:
            terraformVersion: $(terraformVersion)

        - task: AzureCLI@2
          displayName: Terraform Plan
          inputs:
            azureSubscription: 'Azure-Service-Connection'
            scriptType: bash
            scriptLocation: inlineScript
            inlineScript: |
              terraform init -input=false
              terraform plan -input=false -out=tfplan
```

This example assumes the AzureRM backend is configured to use the authenticated Azure CLI identity.

The backend and provider authentication settings must both be compatible with the selected authentication method.

## 11. Configure Terraform Apply

The Apply stage deploys infrastructure.

Example:

```yaml
- stage: Apply
  displayName: Terraform Apply
  dependsOn: Plan

  jobs:
    - deployment: ApplyTerraform
      environment: production

      strategy:
        runOnce:
          deploy:
            steps:
              - checkout: self

              - task: TerraformInstaller@1
                inputs:
                  terraformVersion: $(terraformVersion)

              - task: AzureCLI@2
                displayName: Terraform Apply
                inputs:
                  azureSubscription: 'Azure-Service-Connection'
                  scriptType: bash
                  scriptLocation: inlineScript
                  inlineScript: |
                    terraform init -input=false
                    terraform apply -input=false -auto-approve
```

**Important:** This simplified example creates a new plan during the Plan stage but generates another plan during Apply. For production, securely publish and transfer the exact reviewed plan file, verify its integrity, and apply that saved plan after approval.

Configure approvals and checks on the Azure DevOps `production` Environment.

## 12. Understand Pipeline Stages

| Stage | Purpose |
|---|---|
| Validate | Checks Terraform configuration |
| Plan | Previews infrastructure changes |
| Security Scan | Detects security issues |
| Approval | Waits for authorized review |
| Apply | Deploys infrastructure |

Separating these stages makes pipelines easier to maintain and troubleshoot.

## 13. Terraform Remote State in Azure DevOps

For team-based infrastructure management, use Azure Blob Storage as the Terraform remote backend.

Example:

```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "terraform-state-rg"
    storage_account_name = "YOUR_STORAGE_ACCOUNT"
    container_name       = "tfstate"
    key                  = "production.tfstate"
    use_azuread_auth     = true
  }
}
```

The pipeline identity needs the appropriate Blob data permissions.

Remote State helps provide:

- Centralized state storage.
- Team collaboration.
- State locking.
- Consistent infrastructure management.

## 14. Add Terraform Security Scanning

Security scanning should be included before infrastructure deployment.

Common tools:

- Trivy
- Checkov
- TFLint

Example:

```yaml
- script: |
    trivy config .
  displayName: Terraform Security Scan
```

The scanning tool must be installed on the agent or made available through an approved pipeline task.

Configure severity thresholds and failure conditions according to organizational security policies.

## 15. Azure DevOps Pipeline Triggers

### Trigger on Main Branch

```yaml
trigger:
  branches:
    include:
      - main
```

### Trigger on Pull Request

```yaml
pr:
  branches:
    include:
      - main
```

### Manual Trigger

A pipeline can also be started manually from the Azure DevOps Pipelines interface.

For Production infrastructure, restrict deployment permissions and require approval.

## 16. Best Practices

- Use YAML pipelines stored in Git.
- Use secure Azure service connections.
- Prefer Workload Identity Federation.
- Avoid hardcoded credentials.
- Store Terraform State remotely.
- Commit `.terraform.lock.hcl`.
- Run Format and Validate before Plan.
- Add Infrastructure as Code security scanning.
- Protect Production environments.
- Require approval before Production deployment.
- Secure plan artifacts.
- Use separate identities for different environments.
- Apply least-privilege permissions.
- Review every infrastructure plan before applying.

## 17. Common Pipeline Errors

### Error 1: Terraform Command Not Found

Cause: Terraform is not installed on the agent.

Solution: Install Terraform using an approved installer task or script.

### Error 2: Azure Authentication Failed

Possible causes:

- Invalid service connection.
- Incorrect authentication configuration.
- Expired credentials.
- Missing RBAC permissions.
- Federated identity configuration mismatch.

Solution: Verify the service connection and Azure permissions.

### Error 3: Terraform Backend Initialization Failed

Possible causes:

- Incorrect Storage Account.
- Missing Blob Container.
- Incorrect backend configuration.
- Missing Blob data permissions.

Solution: Verify the backend configuration and pipeline identity permissions.

### Error 4: Terraform Plan Failed

Possible causes:

- Invalid Terraform configuration.
- Missing variables.
- Azure resource configuration errors.
- Insufficient permissions.

Solution: Review pipeline logs and run Terraform validation.

### Error 5: Approval Pending

Cause: A Production Environment approval or check is waiting.

Solution: Verify the configured approvers and deployment permissions.

## 18. Real-World DevOps Use Case

Suppose an organization manages Azure infrastructure using Terraform.

A developer updates the Terraform configuration and pushes the code to Azure Repos.

Azure Pipelines automatically:

1. Downloads the repository.
2. Installs Terraform.
3. Initializes the configuration.
4. Checks Terraform formatting.
5. Validates the configuration.
6. Runs security scanning.
7. Generates a Terraform Plan.
8. Waits for Production approval.
9. Applies the approved plan.
10. Verifies the deployed Azure resources.

This process provides repeatable and controlled infrastructure deployment.

## 19. Interview Questions and Answers

**Q1. What is Azure Pipelines?**

Azure Pipelines is a CI/CD service used to automate building, testing, and deploying applications and infrastructure.

**Q2. How can Terraform be integrated with Azure DevOps?**

Terraform can be integrated using YAML pipelines, Terraform CLI, and secure Azure service connections.

**Q3. What is a Service Connection?**

A Service Connection provides an authenticated connection between Azure DevOps and an external service such as Azure.

**Q4. What is the purpose of Terraform Init?**

It initializes Terraform providers and backend configuration.

**Q5. What does Terraform Plan do?**

It previews infrastructure changes before deployment.

**Q6. What does Terraform Apply do?**

It applies the planned infrastructure changes.

**Q7. Why use remote state in Azure DevOps?**

It provides centralized state storage and supports team collaboration and state locking.

**Q8. Why are Production approvals important?**

They provide an additional review and control step before infrastructure changes are deployed.

**Q9. What is Workload Identity Federation?**

It enables secure identity-based authentication without storing long-lived client secrets.

**Q10. Which tools can scan Terraform configuration?**

Trivy, Checkov, and TFLint are commonly used tools.

## 20. Key Takeaways

- Azure Pipelines automates Terraform deployment.
- YAML defines pipeline stages and jobs.
- Azure Service Connections provide authentication.
- Terraform Init, Format, Validate, and Plan are essential pipeline steps.
- Terraform Apply deploys infrastructure.
- Remote State supports collaboration.
- Security scanning helps identify misconfigurations.
- Production deployments should have approval controls.

**Conclusion:** Terraform CI/CD with Azure DevOps helps organizations automate Azure infrastructure deployment through secure, repeatable, and controlled pipelines.
