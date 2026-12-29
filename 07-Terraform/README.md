
# Terraform – Infrastructure as Code (IaC)

## 1. Introduction to Terraform

Terraform is an Infrastructure as Code (IaC) tool developed by HashiCorp.

It allows DevOps Engineers to create, manage, and update cloud infrastructure using configuration files instead of manually creating resources through a cloud portal.

Terraform supports multiple cloud providers, including:

- Microsoft Azure
- Amazon Web Services (AWS)
- Google Cloud Platform (GCP)

## 2. What is Infrastructure as Code (IaC)?

Infrastructure as Code means managing infrastructure using code and configuration files.

Instead of manually creating resources, we define the required infrastructure in configuration files.

### Example

Without Terraform:
- Open Azure Portal.
- Create a Resource Group.
- Create a Virtual Network.
- Create a Virtual Machine.
- Configure other resources manually.

With Terraform:
- Write infrastructure configuration files.
- Run Terraform commands.
- Terraform creates the required resources.

## 3. Why Do We Use Terraform?

Terraform helps DevOps Engineers to:

- Automate infrastructure provisioning.
- Create repeatable infrastructure.
- Manage cloud resources using code.
- Reduce manual configuration errors.
- Maintain infrastructure version history using Git.
- Manage multiple cloud providers.
- Reuse infrastructure configurations.
- Implement Infrastructure as Code in CI/CD pipelines.

## 4. How Terraform Works

Terraform follows a declarative approach.

We describe the desired infrastructure, and Terraform determines the actions required to achieve that configuration.

### Terraform Workflow

1. Write configuration files.
2. Initialize the Terraform working directory.
3. Format and validate configuration.
4. Review the execution plan.
5. Apply the configuration.
6. Terraform creates or updates infrastructure.
7. Destroy resources when they are no longer required.

## 5. Important Terraform Commands

| Command | Purpose |
|---|---|
| `terraform init` | Initialize the working directory |
| `terraform fmt` | Format configuration files |
| `terraform validate` | Validate configuration |
| `terraform plan` | Preview infrastructure changes |
| `terraform apply` | Create or update infrastructure |
| `terraform destroy` | Destroy managed infrastructure |
| `terraform show` | Display current state information |
| `terraform output` | Display output values |

## 6. Terraform Learning Roadmap

We will cover the following topics step by step:

| No. | Topic | File |
|---|---|---|
| 1 | Terraform Fundamentals | `terraform-fundamentals.md` |
| 2 | Installation and Setup | `terraform-installation-and-setup.md` |
| 3 | Terraform Architecture and Workflow | `terraform-architecture-and-workflow.md` |
| 4 | Providers and Resources | `terraform-providers-and-resources.md` |
| 5 | Variables and Outputs | `terraform-variables-and-outputs.md` |
| 6 | State and Locking | `terraform-state-and-locking.md` |
| 7 | Terraform Modules | `terraform-modules.md` |
| 8 | Functions and Expressions | `terraform-functions-and-expressions.md` |
| 9 | Azure Provider | `terraform-azure-provider.md` |
| 10 | Remote State and Backend | `terraform-remote-state-and-backend.md` |
| 11 | Workspaces and Environments | `terraform-workspaces-and-environments.md` |
| 12 | Security Best Practices | `terraform-security-best-practices.md` |
| 13 | Troubleshooting | `terraform-troubleshooting.md` |
| 14 | CI/CD with GitHub Actions | `terraform-ci-cd-with-github-actions.md` |
| 15 | CI/CD with Azure DevOps | `terraform-ci-cd-with-azure-devops.md` |

## 7. Terraform and Azure

Our primary focus will be Terraform with Microsoft Azure.

We will learn to automate:

- Azure Resource Groups
- Azure Virtual Networks
- Azure Subnets
- Azure Network Security Groups
- Azure Virtual Machines
- Azure Storage Accounts
- Azure Key Vault
- Azure Container Registry
- Azure Kubernetes Service

## 8. Terraform State File

Terraform maintains a state file to track the infrastructure it manages.

Default state file:

`terraform.tfstate`

Important points:

- Terraform uses state to map configuration to real infrastructure.
- State files may contain sensitive information.
- Never commit Terraform state files to a public GitHub repository.
- Use a secure remote backend for team environments.
- Configure appropriate access controls and state locking.

## 9. Terraform with Git and CI/CD

Terraform can be integrated with GitHub Actions and Azure DevOps.

Example workflow:

1. Developer pushes Terraform code to GitHub.
2. CI/CD pipeline starts.
3. Terraform initializes.
4. Configuration is validated.
5. Terraform plan is generated and reviewed.
6. Approved changes are applied.
7. Infrastructure is provisioned in Azure.

## 10. Hands-on Projects

After completing the theory, we will build practical projects:

### Project 1: Azure Resource Group Automation
Create and manage an Azure Resource Group using Terraform.

### Project 2: Azure Storage Account Automation
Create an Azure Storage Account using Terraform.

### Project 3: Azure Virtual Network Automation
Create a Virtual Network, Subnets, and Network Security Groups.

### Project 4: Azure Infrastructure Deployment
Deploy multiple Azure resources using reusable Terraform modules.

### Project 5: Terraform CI/CD Pipeline
Automate Terraform validation, planning, and deployment using GitHub Actions or Azure DevOps.

## 11. Important Security and Cost Considerations

- Never store cloud credentials directly in Terraform files.
- Use secure authentication methods.
- Follow the principle of least privilege.
- Protect Terraform state files.
- Review `terraform plan` before applying changes.
- Check Azure pricing before creating resources.
- Delete unused lab resources to avoid unexpected charges.
- Be careful with `terraform destroy` because it can delete infrastructure and data.

## 12. Learning Objectives

After completing this section, you should be able to:

- Understand Infrastructure as Code.
- Write Terraform configuration files.
- Manage cloud infrastructure using Terraform.
- Understand providers, resources, variables, and outputs.
- Manage Terraform state.
- Create reusable Terraform modules.
- Automate Azure infrastructure.
- Integrate Terraform with CI/CD pipelines.
- Follow Terraform security best practices.

---

**Goal:** Become confident in using Terraform to automate and manage Azure infrastructure as a DevOps Engineer.
