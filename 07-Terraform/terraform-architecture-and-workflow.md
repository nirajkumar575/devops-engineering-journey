# Terraform Architecture and Workflow

## 1. Introduction

Terraform Architecture explains how Terraform components work together to provision and manage infrastructure.

Terraform follows a workflow in which configuration files are evaluated, providers interact with infrastructure platforms, and state tracks managed resources.

## 2. Terraform Architecture

The major components of Terraform architecture are:

1. Terraform CLI
2. Terraform Core
3. Terraform Providers
4. Terraform Configuration Files
5. Terraform State
6. Backend

### Architecture Diagram

```text
       DevOps Engineer
              |
              v
       Terraform CLI
              |
              v
        Terraform Core
              |
       +------+------+
       |             |
       v             v
 Configuration    State File
    Files
       |
       v
 Terraform Provider
       |
       v
  Cloud Platform
       |
       v
 Azure Infrastructure
```

## 3. Terraform CLI

Terraform CLI is the command-line interface used to interact with Terraform.

It allows engineers to execute commands such as:

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform destroy
```

## 4. Terraform Core

Terraform Core is responsible for processing Terraform configuration and managing the execution workflow.

Its responsibilities include:

- Reading configuration files.
- Evaluating variables and expressions.
- Comparing desired configuration with state.
- Creating an execution plan.
- Coordinating resource operations through providers.
- Updating Terraform state.

## 5. Terraform Providers

Providers are plugins that allow Terraform to communicate with external platforms and services.

Examples:

| Provider | Platform |
|---|---|
| `azurerm` | Microsoft Azure |
| `aws` | Amazon Web Services |
| `google` | Google Cloud |
| `kubernetes` | Kubernetes |

Example Azure provider configuration:

```hcl
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}
```

The version constraint is an example. Production projects should select and test a provider version compatible with their configuration.

## 6. Terraform Configuration Files

Terraform configuration files describe the desired infrastructure.

Common files:

| File | Purpose |
|---|---|
| `main.tf` | Main resource configuration |
| `providers.tf` | Provider configuration |
| `variables.tf` | Input variables |
| `outputs.tf` | Output values |
| `terraform.tfvars` | Variable values |

Terraform loads all `.tf` files in the same working directory as one configuration.

## 7. Terraform State

Terraform State maintains information about resources managed by Terraform.

Default state file:

```text
terraform.tfstate
```

Example:

Suppose Terraform creates an Azure Resource Group.

Terraform records information about that resource in its state.

When we modify the configuration, Terraform uses the state to determine which changes are required.

Important points:

- State helps Terraform map configuration to real infrastructure.
- State may contain sensitive information.
- Do not commit state files to public GitHub repositories.
- Use secure remote state for team environments.

## 8. Terraform Backend

A backend determines where Terraform stores its state.

Common backend options include:

- Local Backend
- Azure Storage Backend
- Amazon S3 Backend
- Google Cloud Storage Backend

Example Azure backend:

```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "terraform-state-rg"
    storage_account_name = "terraformstate123"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
  }
}
```

The example requires the Azure Storage resources to exist and valid authentication to be configured before initialization.

## 9. Terraform Workflow

Terraform generally follows these steps:

### Step 1: Write Configuration

Create Terraform configuration files.

Example:

```hcl
terraform {
  required_version = ">= 1.0"
}
```

### Step 2: Initialize Terraform

```bash
terraform init
```

This initializes the working directory and downloads required providers and modules.

### Step 3: Format Configuration

```bash
terraform fmt
```

This formats Terraform configuration files.

### Step 4: Validate Configuration

```bash
terraform validate
```

This checks configuration syntax and internal consistency.

### Step 5: Generate Execution Plan

```bash
terraform plan
```

Terraform compares the desired configuration with the current state and available resource information to calculate proposed changes.

### Step 6: Apply Configuration

```bash
terraform apply
```

Terraform performs the approved changes.

### Step 7: Destroy Infrastructure

```bash
terraform destroy
```

This removes resources managed by the configuration, subject to dependencies and lifecycle rules.

**Warning:** Destroy can permanently delete infrastructure and data. Always review the proposed plan before confirming.

## 10. Terraform Dependency Graph

Terraform builds a dependency graph to determine the order in which resources should be created, updated, or destroyed.

Example:

```text
Resource Group
      |
      v
Virtual Network
      |
      v
Subnet
      |
      v
Virtual Machine
```

In this example:

- The Virtual Network depends on the Resource Group.
- The Subnet depends on the Virtual Network.
- The Virtual Machine may depend on the Subnet.

Terraform uses these dependencies to determine execution order.

## 11. Terraform Execution Plan

The execution plan shows what Terraform intends to do.

Common plan symbols:

| Symbol | Meaning |
|---|---|
| `+` | Create resource |
| `-` | Destroy resource |
| `~` | Update resource in-place |
| `-/+` | Destroy and recreate resource |

Example:

```text
Plan: 1 to add, 0 to change, 0 to destroy.
```

This means Terraform plans to create one resource without changing or destroying existing resources.

## 12. Real-World DevOps Workflow

A typical infrastructure automation workflow:

```text
Developer
    |
    v
Write Terraform Code
    |
    v
Push Code to GitHub
    |
    v
CI/CD Pipeline
    |
    v
terraform init
    |
    v
terraform validate
    |
    v
terraform plan
    |
    v
Review and Approval
    |
    v
terraform apply
    |
    v
Azure Infrastructure
```

This workflow helps teams manage infrastructure changes through version control and approval processes.

## 13. Terraform Architecture Best Practices

- Keep configuration organized into meaningful files.
- Pin provider versions appropriately.
- Use reusable modules.
- Protect Terraform state.
- Use remote state for team environments.
- Review plans before applying changes.
- Use least-privilege permissions.
- Keep secrets outside source code.
- Maintain infrastructure code in Git.
- Use approval controls for production changes.

## 14. Interview Questions and Answers

**Q1. What are the major components of Terraform architecture?**

Terraform CLI, Terraform Core, Providers, Configuration Files, State, and Backend.

**Q2. What is Terraform Core?**

Terraform Core processes configuration, builds execution plans, coordinates providers, and manages state.

**Q3. What is a Terraform Provider?**

A provider is a plugin that allows Terraform to interact with cloud platforms and external services.

**Q4. What is Terraform State?**

Terraform State tracks the infrastructure managed by Terraform.

**Q5. What is a Terraform Backend?**

A backend determines where Terraform stores its state.

**Q6. What is a Dependency Graph?**

It represents dependencies between resources and helps Terraform determine their execution order.

**Q7. What does `terraform plan` do?**

It previews proposed infrastructure changes before they are applied.

**Q8. What is the difference between `terraform plan` and `terraform apply`?**

`plan` previews changes, while `apply` executes the changes.

**Q9. What does `-/+` mean in a Terraform plan?**

It indicates that Terraform will destroy and recreate a resource.

**Q10. Why should Terraform state be protected?**

State may contain sensitive information and is important for tracking managed infrastructure.

---

**Conclusion:** Understanding Terraform architecture and workflow helps DevOps Engineers manage infrastructure changes safely, consistently, and efficiently.
