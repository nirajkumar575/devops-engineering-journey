# Azure Infrastructure Automation with Terraform

## 1. What Is Infrastructure as Code (IaC)?

Infrastructure as Code (IaC) is the practice of managing and provisioning infrastructure using configuration files instead of manual portal operations.

With IaC, DevOps Engineers can automate the creation of:

- Virtual Machines
- Virtual Networks
- Storage Accounts
- Azure App Services
- Azure Kubernetes Service
- Databases
- Network Security Groups

## 2. What Is Terraform?

Terraform is an Infrastructure as Code tool developed by HashiCorp.

It allows engineers to define infrastructure using declarative configuration files.

Terraform supports multiple cloud providers, including:

- Microsoft Azure
- AWS
- Google Cloud
- Oracle Cloud

For Azure, Terraform commonly uses the AzureRM provider.

## 3. How Terraform Works

Terraform follows a workflow:

```text
Terraform Configuration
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
     terraform apply
          |
          v
    Azure Resources
```

## 4. Important Terraform Files

| File | Purpose |
|---|---|
| main.tf | Main infrastructure configuration |
| variables.tf | Input variable definitions |
| outputs.tf | Output values |
| providers.tf | Provider configuration |
| terraform.tfvars | Variable values |
| .terraform.lock.hcl | Provider dependency lock file |
| terraform.tfstate | Infrastructure state |

**Important:** Terraform state files may contain sensitive information. Never commit state files or secret-containing variable files to a public Git repository.

## 5. Terraform Provider for Azure

A provider allows Terraform to communicate with a cloud platform.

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
  subscription_id = var.subscription_id
}
```

The AzureRM provider is used to manage Azure resources.

## 6. Create an Azure Resource Group

Example `main.tf`:

```hcl
resource "azurerm_resource_group" "example" {
  name     = "terraform-practice-rg"
  location = "Central India"

  tags = {
    Environment = "Development"
    ManagedBy   = "Terraform"
  }
}
```

This configuration defines an Azure Resource Group.

## 7. Variables in Terraform

Variables help make configurations reusable.

Example `variables.tf`:

```hcl
variable "resource_group_name" {
  description = "Azure resource group name"
  type        = string
  default     = "terraform-practice-rg"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "Central India"
}
```

Use the variables in `main.tf`:

```hcl
resource "azurerm_resource_group" "example" {
  name     = var.resource_group_name
  location = var.location
}
```

## 8. Terraform Outputs

Outputs display useful information after deployment.

Example `outputs.tf`:

```hcl
output "resource_group_name" {
  value = azurerm_resource_group.example.name
}

output "resource_group_location" {
  value = azurerm_resource_group.example.location
}
```

## 9. Important Terraform Commands

Initialize Terraform:

```bash
terraform init
```

Format configuration files:

```bash
terraform fmt
```

Validate configuration:

```bash
terraform validate
```

Preview infrastructure changes:

```bash
terraform plan
```

Deploy infrastructure:

```bash
terraform apply
```

Destroy Terraform-managed infrastructure:

```bash
terraform destroy
```

Check Terraform version:

```bash
terraform version
```

**Important:** Review the execution plan before applying changes. `terraform destroy` can delete real infrastructure and should only be used when you intend to remove those resources.

## 10. Terraform State Management

Terraform state tracks the infrastructure managed by Terraform.

It helps Terraform understand:
- Which resources exist.
- Which resources it manages.
- What changes are required.
- How configuration maps to real infrastructure.

For team environments, use a secure remote backend.

Azure Blob Storage can be used as a Terraform remote state backend.

Best practices:
- Enable appropriate access controls.
- Protect state data.
- Use state locking where supported by the backend.
- Enable storage recovery features where appropriate.
- Never manually edit state files unless you fully understand the consequences.

## 11. Terraform with Azure DevOps

Terraform can be integrated with Azure Pipelines.

Example workflow:

```text
Developer
    |
    v
Azure Repos
    |
    v
Azure Pipeline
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
Approval
    |
    v
terraform apply
    |
    v
Azure Infrastructure
```

A DevOps Engineer should:
- Maintain Terraform modules.
- Configure secure authentication.
- Manage remote state.
- Review infrastructure plans.
- Automate deployments.
- Protect production resources.

## 12. Terraform vs ARM Templates vs Bicep

| Feature | Terraform | ARM Templates | Bicep |
|---|---|---|---|
| Developer | HashiCorp | Microsoft | Microsoft |
| Language | HCL | JSON | Bicep |
| Cloud Support | Multi-cloud | Azure | Azure |
| State Management | Terraform state | Azure Resource Manager | Azure Resource Manager |
| Reusability | Modules | Templates | Modules |
| Main Use | Infrastructure automation | Azure deployments | Azure deployments |

## 13. Security Best Practices

- Never hardcode passwords.
- Use secure authentication methods.
- Prefer Managed Identity or workload identity federation where supported.
- Store secrets in Azure Key Vault.
- Protect Terraform state.
- Use least-privilege permissions.
- Review Terraform plans.
- Scan configuration files for security issues.
- Avoid committing secret files to GitHub.

## 14. Common Terraform Problems

| Problem | Possible Cause |
|---|---|
| Provider initialization failure | Incorrect provider configuration |
| Authentication failure | Invalid Azure credentials |
| Resource already exists | Existing resource not imported into state |
| State lock error | Another operation is using the state |
| Deployment failure | Invalid configuration or Azure restrictions |
| Unexpected resource deletion | Incorrect configuration or state |

## 15. Interview Questions

**Q1. What is Infrastructure as Code?**

IaC is the practice of managing infrastructure using configuration files instead of manual provisioning.

**Q2. What is Terraform?**

Terraform is an Infrastructure as Code tool used to provision and manage infrastructure across cloud platforms.

**Q3. What is a Terraform provider?**

A provider is a plugin that allows Terraform to interact with a platform such as Azure.

**Q4. What is Terraform state?**

Terraform state stores information about infrastructure managed by Terraform.

**Q5. What is the purpose of terraform plan?**

It previews the changes Terraform intends to make before applying them.

**Q6. What is terraform apply?**

It applies the planned infrastructure changes.

**Q7. Why is remote state important?**

It allows teams to share and securely manage infrastructure state.

**Q8. What is a Terraform module?**

A module is a reusable collection of Terraform configuration files.

## 16. Future Practical Lab

In a future lab, we will:

1. Install Terraform or use a suitable cloud environment.
2. Configure Azure authentication.
3. Create a Terraform project.
4. Create an Azure Resource Group.
5. Create a Virtual Network.
6. Configure variables and outputs.
7. Run Terraform plan and apply.
8. Configure remote state.
9. Integrate Terraform with CI/CD.
10. Clean up practice resources.

**Cost Warning:** Terraform itself does not charge for creating infrastructure, but the Azure resources it provisions may incur charges. Always review the plan, check pricing, and remove unused resources.

## Conclusion

Terraform is an essential Infrastructure as Code tool for Azure DevOps Engineers.

A DevOps Engineer should understand providers, resources, variables, modules, state management, remote backends, and CI/CD integration.
