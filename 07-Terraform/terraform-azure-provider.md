# Terraform Azure Provider (AzureRM)

## 1. Introduction

Terraform can manage Microsoft Azure infrastructure using the AzureRM Provider.

AzureRM stands for Azure Resource Manager.

The AzureRM Provider allows Terraform to create, update, and delete Azure resources through Azure Resource Manager APIs.

Provider name:

```hcl
azurerm
```

Provider source:

```text
hashicorp/azurerm
```

## 2. What is Azure Resource Manager (ARM)?

Azure Resource Manager is the management layer used to deploy and manage Azure resources.

It provides a consistent way to manage:

- Resource Groups
- Virtual Machines
- Virtual Networks
- Storage Accounts
- Network Security Groups
- Azure Kubernetes Service
- Other Azure services

Terraform communicates with Azure through the AzureRM Provider, which interacts with Azure Resource Manager APIs.

## 3. AzureRM Provider Configuration

Terraform requires provider configuration to manage Azure resources.

Example:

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

### Explanation

| Configuration | Purpose |
|---|---|
| `required_providers` | Declares required provider |
| `source` | Provider source address |
| `version` | Provider version constraint |
| `provider "azurerm"` | Configures Azure provider |
| `features {}` | AzureRM provider configuration block |

The example uses the AzureRM 4.x version family. Always check compatibility before upgrading providers.

## 4. Azure Authentication

Terraform needs authentication to access Azure.

Common authentication methods:

1. Azure CLI Authentication
2. Service Principal Authentication
3. Managed Identity
4. Workload Identity Federation

### A. Azure CLI Authentication

This is convenient for local learning and interactive environments.

First, sign in:

```bash
az login
```

Check the active subscription:

```bash
az account show
```

List available subscriptions:

```bash
az account list --output table
```

Select the required subscription:

```bash
az account set --subscription "SUBSCRIPTION_ID"
```

Terraform can use the authenticated Azure CLI identity when configured for Azure CLI authentication.

### B. Service Principal Authentication

A Service Principal is an identity used by applications and automation tools to access Azure resources.

It can be used for CI/CD authentication.

Important credentials may include:

- Tenant ID
- Client ID
- Client Secret or certificate

Avoid placing secrets directly in Terraform configuration files.

### C. Managed Identity

Managed Identity provides an Azure-managed identity to supported Azure resources.

Advantages:

- No need to manage application passwords.
- Supports identity-based authentication.
- Can be assigned specific Azure permissions.

### D. Workload Identity Federation

Workload Identity Federation allows external workloads, such as GitHub Actions, to authenticate with Azure without storing long-lived client secrets.

It is useful for secure CI/CD pipelines.

## 5. Create an Azure Resource Group Using Terraform

Let's understand how Terraform creates an Azure Resource Group.

### Project Structure

```text
terraform-azure/
├── providers.tf
├── main.tf
├── variables.tf
└── outputs.tf
```

### Step 1: Create providers.tf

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

### Step 2: Create variables.tf

```hcl
variable "resource_group_name" {
  type        = string
  description = "Azure Resource Group name"
  default     = "terraform-learning-rg"
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "Central India"
}
```

### Step 3: Create main.tf

```hcl
resource "azurerm_resource_group" "example" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    Environment = "Learning"
    ManagedBy   = "Terraform"
  }
}
```

### Step 4: Create outputs.tf

```hcl
output "resource_group_name" {
  value = azurerm_resource_group.example.name
}

output "resource_group_id" {
  value = azurerm_resource_group.example.id
}

output "resource_group_location" {
  value = azurerm_resource_group.example.location
}
```

## 6. Initialize Terraform

Run:

```bash
terraform init
```

Terraform downloads the AzureRM Provider and initializes the working directory.

## 7. Validate Terraform Configuration

```bash
terraform fmt
terraform validate
```

These commands format and validate the configuration.

## 8. Preview Infrastructure Changes

```bash
terraform plan
```

Terraform displays the proposed changes.

Review the plan before creating Azure resources.

## 9. Apply Terraform Configuration

```bash
terraform apply
```

Terraform asks for confirmation before applying the changes unless automatic approval is configured.

After successful execution, the Azure Resource Group is created.

## 10. Verify Resource Group in Azure

Using Azure CLI:

```bash
az group list --output table
```

Check a specific Resource Group:

```bash
az group show \
  --name terraform-learning-rg \
  --output table
```

You can also verify the Resource Group through the Azure Portal.

## 11. Destroy Terraform Resources

When the learning exercise is complete:

```bash
terraform destroy
```

Terraform displays the resources that will be destroyed and asks for confirmation.

**Important:** Review the destruction plan carefully. Do not run this command against shared or production infrastructure. Destroying a Resource Group may also delete resources inside it.

## 12. Azure Provider Environment Variables

Azure authentication and configuration can use environment variables.

Examples include:

```bash
ARM_CLIENT_ID
ARM_TENANT_ID
ARM_SUBSCRIPTION_ID
ARM_CLIENT_SECRET
```

For environments using a client secret, provide the secret through a secure environment or secret manager.

Never commit secret values to GitHub or place them directly in `.tf` files.

## 13. Terraform Azure Best Practices

- Use the official AzureRM Provider.
- Define and maintain provider version constraints.
- Commit `.terraform.lock.hcl`.
- Use Azure CLI authentication for interactive learning.
- Prefer Managed Identity or Workload Identity Federation where supported.
- Follow least-privilege RBAC permissions.
- Store Terraform state securely.
- Use Azure Key Vault for appropriate secret-management workflows.
- Review Terraform plans before applying changes.
- Use resource tags for cost and ownership tracking.
- Check Azure pricing before creating resources.
- Remove unused learning resources safely.

## 14. Real-World DevOps Use Case

Suppose a company needs Azure infrastructure for development and production.

A DevOps Engineer can use Terraform to:

1. Authenticate with Azure.
2. Configure the AzureRM Provider.
3. Create Resource Groups.
4. Create Virtual Networks.
5. Provision Virtual Machines.
6. Configure Storage Accounts.
7. Manage infrastructure through Git.
8. Deploy infrastructure through CI/CD pipelines.

This makes Azure infrastructure repeatable and easier to maintain.

## 15. Interview Questions and Answers

**Q1. What is AzureRM Provider?**

AzureRM is the Terraform provider used to manage Microsoft Azure resources.

**Q2. What is Azure Resource Manager?**

Azure Resource Manager is the management layer used to deploy and manage Azure resources.

**Q3. What is the provider name for Azure?**

`azurerm`

**Q4. How do you authenticate Terraform with Azure?**

Common methods include Azure CLI, Service Principal, Managed Identity, and Workload Identity Federation.

**Q5. What is a Service Principal?**

A Service Principal is an application identity used to access Azure resources.

**Q6. What is Managed Identity?**

Managed Identity provides an Azure-managed identity for supported resources and applications.

**Q7. What is Workload Identity Federation?**

It enables external workloads to authenticate with Azure without storing long-lived client secrets.

**Q8. What does `az account show` do?**

It displays information about the currently selected Azure subscription.

**Q9. Which Terraform command creates Azure resources?**

`terraform apply`

**Q10. How can you verify an Azure Resource Group?**

Using Azure Portal or:

```bash
az group show --name RESOURCE_GROUP_NAME
```

---

## 16. Key Takeaways

- AzureRM is the Terraform provider for Microsoft Azure.
- Azure Resource Manager manages Azure resources.
- Terraform needs authentication to access Azure.
- Azure CLI is convenient for interactive learning.
- Managed Identity and Workload Identity Federation support secure automation.
- Terraform can manage Azure resources through configuration files.
- Always review plans and monitor cloud costs.

**Conclusion:** Terraform Azure Provider allows DevOps Engineers to automate Azure infrastructure using Infrastructure as Code.
