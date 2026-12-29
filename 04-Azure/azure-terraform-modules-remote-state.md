# Terraform Modules, Remote State and Workspaces on Azure

## 1. Introduction

Terraform provides features that help DevOps engineers manage infrastructure in a reusable, organized, and collaborative way.

Three important concepts are:

- **Modules:** Reusable Terraform configurations.
- **Remote State:** Stores Terraform state in a shared remote location.
- **Workspaces:** Maintain separate state files for different environments.

These concepts are important when managing Azure infrastructure in real-world projects.

---

## 2. What Are Terraform Modules?

A Terraform module is a collection of Terraform configuration files grouped together for reuse.

Instead of writing the same infrastructure configuration repeatedly, we can create a module and use it multiple times.

### Benefits

- Code reusability.
- Consistent infrastructure.
- Easier maintenance.
- Better project organization.
- Simplified collaboration.

### Example Project Structure

```text
terraform-azure-project/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── providers.tf
│
└── modules/
    └── resource-group/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

### Module: main.tf

```hcl
resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
}
```

### Module: variables.tf

```hcl
variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}
```

### Module: outputs.tf

```hcl
output "resource_group_name" {
  value = azurerm_resource_group.this.name
}

output "resource_group_location" {
  value = azurerm_resource_group.this.location
}
```

### Calling the Module

In the root `main.tf` file:

```hcl
module "resource_group" {
  source = "./modules/resource-group"

  resource_group_name = "devops-practice-rg"
  location            = "Central India"
}
```

Terraform can now create the resource group using the reusable module.

---

## 3. What Is Terraform State?

Terraform state is a file that stores information about the infrastructure managed by Terraform.

The default state file is:

```text
terraform.tfstate
```

It helps Terraform understand:

- Which resources it manages.
- Resource IDs and attributes.
- Relationships between resources.
- Changes required during the next execution.

### Important Commands

```bash
terraform state list
terraform state show RESOURCE_ADDRESS
terraform state pull
```

**Important:** Terraform state can contain sensitive information. Never upload state files to a public GitHub repository.

Add these entries to `.gitignore`:

```gitignore
.terraform/
*.tfstate
*.tfstate.*
crash.log
crash.*.log
*.tfplan
.terraform.lock.hcl.backup
```

Keep `.terraform.lock.hcl` under version control so provider selections remain consistent.

---

## 4. What Is Remote State?

Remote state means storing Terraform state in a remote storage system instead of keeping it only on a local computer.

For Azure projects, Azure Blob Storage is commonly used.

### Benefits

- Team members can access shared state.
- State is stored centrally.
- Better collaboration.
- Supports state locking through Azure Blob Storage leases.
- Easier integration with CI/CD pipelines.

### Architecture

```text
DevOps Engineer
       |
       v
Terraform CLI
       |
       v
Azure Blob Storage
       |
       v
Terraform State File
       |
       v
Azure Infrastructure
```

---

## 5. Azure Storage Backend Configuration

Terraform supports the AzureRM backend for storing state in Azure Blob Storage.

Example:

```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "terraform-state-rg"
    storage_account_name = "terraformstate123"
    container_name       = "tfstate"
    key                  = "devops-project.tfstate"
  }
}
```

The backend storage account and container must exist before initializing this backend.

### Initialize Backend

```bash
terraform init
```

Terraform initializes the backend and configures remote state access.

### Important Security Practices

- Enable storage account encryption.
- Restrict storage network access.
- Use Microsoft Entra ID authentication where supported.
- Assign only the required storage data permissions.
- Never commit access keys or SAS tokens.
- Enable appropriate backup and recovery protections.

---

## 6. What Is Terraform Workspace?

Terraform workspaces allow multiple state instances to be maintained using the same Terraform configuration.

For example:

- Development
- Testing
- Production

Each workspace has its own state.

### Workspace Commands

List workspaces:

```bash
terraform workspace list
```

Create a workspace:

```bash
terraform workspace new dev
```

Select a workspace:

```bash
terraform workspace select dev
```

Show the current workspace:

```bash
terraform workspace show
```

Create another workspace:

```bash
terraform workspace new production
```

Delete a workspace:

```bash
terraform workspace delete dev
```

Do not delete a workspace containing infrastructure state unless you have intentionally handled its resources and state.

---

## 7. Using Workspace Variables

Terraform provides the `terraform.workspace` expression.

Example:

```hcl
locals {
  environment = terraform.workspace
}

resource "azurerm_resource_group" "example" {
  name = "rg-${local.environment}-devops"
  location = "Central India"

  tags = {
    Environment = local.environment
    ManagedBy   = "Terraform"
  }
}
```

The resource group name changes based on the selected workspace.

**Important:** Workspaces separate state, but they do not automatically provide complete security or isolation between production and development. For critical environments, separate configurations, state backends, subscriptions, and access controls may be more appropriate.

---

## 8. Terraform Modules vs Workspaces

| Feature | Modules | Workspaces |
|---|---|---|
| Main purpose | Reuse configuration | Separate state instances |
| Code reuse | Yes | No |
| State separation | Not automatically | Yes |
| Typical use | Reusable infrastructure | Environment-specific state |
| Example | Network module | Dev workspace |

---

## 9. Terraform Import

Terraform import connects an existing infrastructure resource to Terraform state.

Example:

```bash
terraform import azurerm_resource_group.example /subscriptions/SUBSCRIPTION_ID/resourceGroups/EXISTING_RG
```

Before importing, write the corresponding resource configuration in your Terraform files.

Importing a resource does not automatically generate a complete Terraform configuration. Review the resource and configuration carefully.

---

## 10. Terraform Lifecycle Rules

Terraform lifecycle rules control how Terraform handles resource changes.

Example:

```hcl
resource "azurerm_resource_group" "example" {
  name     = "rg-devops-example"
  location = "Central India"

  lifecycle {
    prevent_destroy = true
  }
}
```

Common lifecycle arguments:

| Argument | Purpose |
|---|---|
| prevent_destroy | Prevents Terraform from destroying the resource |
| create_before_destroy | Creates replacement before destroying the old resource |
| ignore_changes | Ignores selected attribute changes |

Use lifecycle rules carefully. They can affect deployment and replacement behavior.

---

## 11. Terraform in CI/CD Pipelines

Terraform can be integrated into GitHub Actions or Azure DevOps Pipelines.

Typical workflow:

```text
Developer Pushes Code
        |
        v
Git Repository
        |
        v
CI/CD Pipeline
        |
        v
terraform fmt -check
        |
        v
terraform validate
        |
        v
terraform plan
        |
        v
Approval
        |
        v
terraform apply
        |
        v
Azure Infrastructure
```

### Recommended Commands

```bash
terraform fmt -check
terraform init
terraform validate
terraform plan
terraform apply
```

Production deployments should use appropriate approvals and access controls.

Use workload identity federation or managed identity where supported instead of storing long-lived credentials.

---

## 12. Best Practices

1. Use reusable modules for common infrastructure.
2. Store state remotely for team projects.
3. Never commit state files to GitHub.
4. Use separate access permissions for environments.
5. Protect production infrastructure.
6. Review Terraform plans before applying changes.
7. Use version control for Terraform configuration.
8. Pin provider versions and commit the dependency lock file.
9. Avoid hardcoding secrets.
10. Back up important state and test recovery procedures.

---

## 13. Common Problems and Solutions

| Problem | Possible Solution |
|---|---|
| Backend initialization failed | Verify storage account and container |
| State lock error | Check whether another Terraform operation is running |
| Permission denied | Review Azure RBAC permissions |
| Module not found | Verify module source path |
| Workspace not selected | Run `terraform workspace select` |
| Resource already exists | Review configuration and consider Terraform import |

Never force-unlock Terraform state without confirming that the original operation is no longer running.

---

## 14. DevOps Interview Questions

**Q1. What is a Terraform module?**

A module is a reusable collection of Terraform configuration files.

**Q2. What is Terraform state?**

Terraform state stores information about infrastructure managed by Terraform.

**Q3. What is remote state?**

Remote state stores Terraform state in a shared remote storage system.

**Q4. Why use Azure Blob Storage for Terraform state?**

It provides centralized state storage and supports state locking through Azure Blob Storage leases.

**Q5. What is a Terraform workspace?**

A workspace maintains a separate state instance using the same Terraform configuration.

**Q6. What is the difference between a module and a workspace?**

Modules provide code reuse, while workspaces provide separate state instances.

**Q7. What is Terraform import?**

It connects an existing infrastructure resource to Terraform state.

**Q8. Why should Terraform state not be committed to GitHub?**

Because state may contain sensitive infrastructure details and secret values.

**Q9. What is prevent_destroy?**

It is a lifecycle rule that prevents Terraform from destroying a resource through normal Terraform operations.

**Q10. What is the purpose of terraform init?**

It initializes a Terraform working directory, downloads required providers and modules, and configures the backend.

---

## 15. Future Practical Lab

In a future practical lab, we will:

1. Create an Azure Storage Account for Terraform state.
2. Create a Blob Storage container.
3. Configure the AzureRM backend.
4. Create a reusable Resource Group module.
5. Create development and production workspaces.
6. Run Terraform plan and apply.
7. Verify the remote state.
8. Integrate Terraform with a CI/CD pipeline.

**Cost Warning:** Azure Storage and other resources may incur charges depending on usage and configuration. Use a small configuration, monitor Azure Cost Management, and delete resources that are no longer needed.

---

## 16. Summary

Terraform modules, remote state, and workspaces are important concepts for production-level Infrastructure as Code.

A DevOps Engineer should understand how to:

- Build reusable infrastructure modules.
- Store Terraform state securely.
- Manage infrastructure collaboratively.
- Separate environment state.
- Import existing resources.
- Integrate Terraform with CI/CD pipelines.

These skills are useful for Azure DevOps Engineer and Cloud DevOps Engineer roles.
