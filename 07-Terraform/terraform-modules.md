# Terraform Modules

## 1. Introduction

Terraform Modules are reusable collections of Terraform configuration files.

Modules help DevOps Engineers organize, reuse, and maintain infrastructure code.

Instead of writing the same infrastructure configuration repeatedly, we can create a module and reuse it in multiple projects.

## 2. What is a Terraform Module?

A Terraform Module is a collection of `.tf` files stored in a directory.

Every Terraform configuration has at least one module, known as the Root Module.

Example:

```text
terraform-project/
├── main.tf
├── variables.tf
├── outputs.tf
└── modules/
    └── resource-group/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

In this example:

- The main project is the Root Module.
- `resource-group` is a Child Module.
- The Root Module calls the Child Module.

## 3. Types of Terraform Modules

There are two main module roles.

### A. Root Module

The Root Module is the Terraform configuration in the working directory where Terraform commands are executed.

Example:

```text
terraform-project/
├── main.tf
├── variables.tf
└── outputs.tf
```

Commands such as `terraform init` and `terraform apply` are normally executed from this directory.

### B. Child Module

A Child Module is a reusable module called by another module.

Example:

```text
modules/
└── resource-group/
    ├── main.tf
    ├── variables.tf
    └── outputs.tf
```

Child Modules help separate infrastructure into reusable components.

## 4. Why Do We Use Terraform Modules?

Modules provide several benefits:

- Code reusability.
- Better project organization.
- Reduced code duplication.
- Easier maintenance.
- Standardized infrastructure.
- Improved collaboration.
- Consistent infrastructure deployment.

## 5. Creating Your First Terraform Module

Let's create a reusable Azure Resource Group module.

### Project Structure

```text
terraform-project/
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
└── modules/
    └── resource-group/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

### Step 1: Create Module Directory

```bash
mkdir -p modules/resource-group
```

### Step 2: Create Module main.tf

File:

`modules/resource-group/main.tf`

```hcl
resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location

  tags = var.tags
}
```

### Step 3: Create Module variables.tf

File:

`modules/resource-group/variables.tf`

```hcl
variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "tags" {
  type        = map(string)
  description = "Resource Group tags"
  default     = {}
}
```

### Step 4: Create Module outputs.tf

File:

`modules/resource-group/outputs.tf`

```hcl
output "resource_group_name" {
  description = "Created Resource Group name"
  value       = azurerm_resource_group.this.name
}

output "resource_group_id" {
  description = "Created Resource Group ID"
  value       = azurerm_resource_group.this.id
}
```

## 6. Calling a Child Module

Now call the Resource Group module from the Root Module.

File:

`main.tf`

```hcl
module "dev_resource_group" {
  source = "./modules/resource-group"

  resource_group_name = "devops-dev-rg"
  location            = "Central India"

  tags = {
    Environment = "Development"
    ManagedBy   = "Terraform"
  }
}
```

### Explanation

| Argument | Purpose |
|---|---|
| `module` | Declares a module block |
| `dev_resource_group` | Local module name |
| `source` | Location of the module |
| `resource_group_name` | Input variable passed to the module |
| `location` | Azure region |
| `tags` | Resource metadata |

## 7. Accessing Module Outputs

The Root Module can access outputs from a Child Module.

Example:

File:

`outputs.tf`

```hcl
output "resource_group_name" {
  value = module.dev_resource_group.resource_group_name
}

output "resource_group_id" {
  value = module.dev_resource_group.resource_group_id
}
```

Syntax:

```hcl
module.MODULE_NAME.OUTPUT_NAME
```

## 8. Using the Same Module Multiple Times

One of the biggest advantages of Terraform Modules is reusability.

Example:

```hcl
module "dev_resource_group" {
  source = "./modules/resource-group"

  resource_group_name = "devops-dev-rg"
  location            = "Central India"

  tags = {
    Environment = "Development"
  }
}

module "test_resource_group" {
  source = "./modules/resource-group"

  resource_group_name = "devops-test-rg"
  location            = "Central India"

  tags = {
    Environment = "Testing"
  }
}
```

The same module creates two separate Resource Groups with different input values.

## 9. Types of Module Sources

Terraform supports multiple module sources.

| Source Type | Example |
|---|---|
| Local Directory | `./modules/resource-group` |
| Git Repository | GitHub repository URL |
| Terraform Registry | Registry module source |
| Cloud or Private Registry | Organization module registry |

### Example: Git Module

```hcl
module "example" {
  source = "git::https://github.com/example/terraform-azure-module.git?ref=v1.0.0"
}
```

For production, use a trusted repository and pin a specific release or commit.

### Example: Terraform Registry Module

```hcl
module "example" {
  source  = "Azure/avm-res-resources-resourcegroup/azurerm"
  version = "0.2.1"
}
```

Always verify the module name, source, version, and input variables in the Terraform Registry before using a module.

## 10. Terraform Module Best Practices

- Create modules for reusable infrastructure components.
- Keep modules small and focused.
- Use input variables to customize modules.
- Use outputs to expose useful information.
- Document module inputs and outputs.
- Pin external module versions.
- Test modules before production use.
- Avoid hardcoding secrets.
- Follow consistent naming conventions.
- Use version control for module code.

## 11. Real-World DevOps Use Case

Suppose a company needs the same Azure infrastructure for:

- Development
- Testing
- Staging
- Production

Without Modules:

Engineers may need to copy and modify the same Terraform code repeatedly.

With Modules:

Engineers create reusable modules and call them with different values for each environment.

This improves consistency and reduces code duplication.

## 12. Interview Questions and Answers

**Q1. What is a Terraform Module?**

A Terraform Module is a reusable collection of Terraform configuration files.

**Q2. What is a Root Module?**

The Root Module is the Terraform configuration in the working directory where Terraform commands are executed.

**Q3. What is a Child Module?**

A Child Module is a reusable module called by another module.

**Q4. Why do we use Terraform Modules?**

Modules improve reusability, organization, maintainability, and consistency.

**Q5. What is the purpose of the source argument?**

It specifies where Terraform should find the module.

**Q6. How do you call a module?**

Using a `module` block with a module name and source.

**Q7. How do you access a module output?**

Using:

```hcl
module.MODULE_NAME.OUTPUT_NAME
```

**Q8. Can we use one module multiple times?**

Yes. The same module can be called multiple times with different input values.

**Q9. Where can Terraform modules be stored?**

Modules can be stored locally, in Git repositories, or in public and private registries.

**Q10. What is the main advantage of Terraform Modules?**

They allow infrastructure code to be reused across multiple projects and environments.

---

**Conclusion:** Terraform Modules help DevOps Engineers build reusable, organized, and scalable infrastructure configurations.
