# Terraform Variables and Outputs

## 1. Introduction

Terraform Variables and Outputs help make infrastructure configuration reusable, flexible, and easier to maintain.

- **Variables:** Pass input values into Terraform configuration.
- **Outputs:** Display useful information after Terraform creates or updates infrastructure.

For example, instead of hardcoding an Azure Resource Group name, we can pass it through a variable.

## 2. What are Terraform Variables?

Terraform Variables are used to accept input values in configuration files.

They allow us to reuse the same Terraform code with different values.

### Without Variables

```hcl
resource "azurerm_resource_group" "example" {
  name     = "devops-practice-rg"
  location = "Central India"
}
```

Here, the name and location are hardcoded.

### With Variables

```hcl
variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group"
  default     = "devops-practice-rg"
}

resource "azurerm_resource_group" "example" {
  name     = var.resource_group_name
  location = "Central India"
}
```

Now the Resource Group name can be changed without editing the resource block.

## 3. Variable Block Syntax

```hcl
variable "VARIABLE_NAME" {
  type        = string
  description = "Variable description"
  default     = "value"
}
```

### Important Variable Arguments

| Argument | Purpose |
|---|---|
| `type` | Defines the expected data type |
| `description` | Explains the variable |
| `default` | Provides a default value |
| `sensitive` | Hides the value in normal CLI output where supported |
| `validation` | Defines custom input validation rules |
| `nullable` | Controls whether the value can be null |

## 4. Terraform Variable Data Types

Terraform supports several data types.

### A. String

Stores text values.

```hcl
variable "environment" {
  type    = string
  default = "dev"
}
```

### B. Number

Stores numeric values.

```hcl
variable "vm_count" {
  type    = number
  default = 2
}
```

### C. Boolean

Stores true or false values.

```hcl
variable "enable_monitoring" {
  type    = bool
  default = true
}
```

### D. List

Stores multiple values of the same type in an ordered collection.

```hcl
variable "regions" {
  type    = list(string)
  default = ["centralindia", "eastus"]
}
```

### E. Map

Stores key-value pairs.

```hcl
variable "tags" {
  type = map(string)

  default = {
    environment = "dev"
    project     = "terraform"
  }
}
```

### F. Object

Stores structured values with named attributes.

```hcl
variable "server" {
  type = object({
    name = string
    size = string
  })

  default = {
    name = "dev-server"
    size = "Standard_B1s"
  }
}
```

## 5. Using Variables in Terraform

Terraform variables are referenced using:

```hcl
var.VARIABLE_NAME
```

Example:

```hcl
variable "resource_group_name" {
  type    = string
  default = "devops-rg"
}

variable "location" {
  type    = string
  default = "Central India"
}

resource "azurerm_resource_group" "example" {
  name     = var.resource_group_name
  location = var.location
}
```

This configuration allows us to change the input values without modifying the resource definition.

## 6. What is terraform.tfvars?

The `terraform.tfvars` file is commonly used to provide values for input variables.

Example project structure:

```text
terraform-project/
├── main.tf
├── variables.tf
├── outputs.tf
└── terraform.tfvars
```

### variables.tf

```hcl
variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}
```

### terraform.tfvars

```hcl
resource_group_name = "devops-practice-rg"
location            = "Central India"
```

### main.tf

```hcl
resource "azurerm_resource_group" "example" {
  name     = var.resource_group_name
  location = var.location
}
```

Terraform automatically loads the file named `terraform.tfvars` in the working directory.

**Important:** Do not commit files containing passwords, tokens, or other sensitive values to GitHub.

## 7. Ways to Pass Variable Values

Terraform supports multiple ways to provide variable values.

### A. Default Value

```hcl
variable "environment" {
  type    = string
  default = "dev"
}
```

### B. terraform.tfvars

```hcl
environment = "testing"
```

### C. Command-Line Variable

```bash
terraform apply -var="environment=production"
```

### D. Environment Variable

```bash
export TF_VAR_environment="dev"
```

Terraform can read this as the value of the `environment` input variable.

### E. Custom Variable File

```bash
terraform apply -var-file="testing.tfvars"
```

When multiple sources provide values, Terraform follows defined variable precedence rules. Command-line values and automatically loaded variable files can override lower-precedence defaults.

## 8. Variable Validation

Variable validation helps prevent invalid input values.

Example:

```hcl
variable "environment" {
  type        = string
  description = "Deployment environment"

  validation {
    condition = contains(
      ["dev", "testing", "production"],
      var.environment
    )

    error_message = "Environment must be dev, testing, or production."
  }
}
```

This ensures that only the allowed environment names are accepted.

## 9. Sensitive Variables

Sensitive variables are used for values that should not be displayed normally in Terraform CLI output.

Example:

```hcl
variable "database_password" {
  type      = string
  sensitive = true
}
```

Important:

- Sensitive values may still be stored in Terraform state.
- Do not commit passwords or secrets to Git.
- Use Azure Key Vault or secure CI/CD secret management.
- Protect state files with proper access controls.

## 10. What are Terraform Outputs?

Outputs display useful information from Terraform configuration after operations.

For example, after creating an Azure Resource Group, we can display its name and location.

### Output Syntax

```hcl
output "OUTPUT_NAME" {
  value = EXPRESSION
}
```

### Example

```hcl
output "resource_group_name" {
  value = azurerm_resource_group.example.name
}

output "resource_group_location" {
  value = azurerm_resource_group.example.location
}
```

## 11. Complete Azure Example Using Variables and Outputs

### Project Structure

```text
terraform-project/
├── main.tf
├── variables.tf
├── outputs.tf
└── terraform.tfvars
```

### variables.tf

```hcl
variable "resource_group_name" {
  type        = string
  description = "Azure Resource Group name"
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "Central India"
}

variable "environment" {
  type        = string
  description = "Deployment environment"
  default     = "dev"
}
```

### main.tf

```hcl
resource "azurerm_resource_group" "example" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
```

### outputs.tf

```hcl
output "resource_group_name" {
  description = "Created Resource Group name"
  value       = azurerm_resource_group.example.name
}

output "resource_group_id" {
  description = "Created Resource Group ID"
  value       = azurerm_resource_group.example.id
}

output "resource_group_location" {
  description = "Resource Group location"
  value       = azurerm_resource_group.example.location
}
```

### terraform.tfvars

```hcl
resource_group_name = "terraform-learning-rg"
location            = "Central India"
environment         = "dev"
```

This example also requires the AzureRM provider configuration and Azure authentication covered in the previous topic.

## 12. Important Output Commands

Display all output values:

```bash
terraform output
```

Display one output:

```bash
terraform output resource_group_name
```

Display a sensitive output:

```bash
terraform output -json
```

**Security Warning:** JSON output can expose sensitive values. Protect the output and do not share it publicly.

## 13. Variables vs Outputs

| Variables | Outputs |
|---|---|
| Accept input values | Display resulting values |
| Used to configure resources | Used to expose useful resource information |
| Defined using `variable` | Defined using `output` |
| Referenced using `var.name` | Accessed using `terraform output` |

## 14. Best Practices

- Use variables instead of hardcoding repeated values.
- Add meaningful descriptions.
- Define appropriate data types.
- Use validation for important inputs.
- Separate variables and outputs into dedicated files.
- Mark sensitive inputs as sensitive.
- Never store secrets in public repositories.
- Protect Terraform state.
- Use environment-specific variable files where appropriate.
- Keep reusable configurations in modules.

## 15. Interview Questions and Answers

**Q1. What are Terraform Variables?**

Variables are input values used to make Terraform configuration flexible and reusable.

**Q2. What is terraform.tfvars?**

It is a variable values file that Terraform automatically loads when named `terraform.tfvars`.

**Q3. How do you reference a variable?**

Using `var.VARIABLE_NAME`.

**Q4. What are the common Terraform data types?**

String, Number, Boolean, List, Map, Tuple, and Object.

**Q5. What is the purpose of the sensitive argument?**

It helps prevent sensitive values from being displayed in normal CLI output.

**Q6. Does sensitive = true encrypt a secret in Terraform State?**

No. It does not encrypt the value in state. State must be protected separately.

**Q7. What are Terraform Outputs?**

Outputs expose useful values from Terraform configuration.

**Q8. How do you display Terraform outputs?**

Using:

```bash
terraform output
```

**Q9. What is variable validation?**

Variable validation checks whether an input value satisfies defined conditions.

**Q10. What is the difference between variables and outputs?**

Variables provide input to Terraform, while outputs expose useful information from Terraform-managed infrastructure.

---

**Conclusion:** Terraform Variables and Outputs make infrastructure configurations reusable, flexible, and easier to manage across development, testing, and production environments.
