# Terraform Functions and Expressions

## 1. Introduction

Terraform Functions and Expressions help DevOps Engineers write dynamic, flexible, and reusable infrastructure configurations.

They allow us to:

- Manipulate strings.
- Perform mathematical operations.
- Work with lists and maps.
- Create conditional configurations.
- Generate resource names dynamically.
- Loop through collections.
- Calculate values automatically.

## 2. What are Terraform Expressions?

An Expression is a combination of values, variables, operators, and function calls that Terraform evaluates to produce a result.

Example:

```hcl
variable "environment" {
  type    = string
  default = "dev"
}

locals {
  resource_name = "myapp-${var.environment}-rg"
}
```

Output:

```text
myapp-dev-rg
```

Here, Terraform combines a string with a variable using string interpolation.

## 3. What are Terraform Functions?

Terraform Functions are built-in operations that perform specific tasks.

Example:

```hcl
locals {
  upper_name = upper("devops")
}
```

Result:

```text
DEVOPS
```

Terraform provides functions for strings, numbers, collections, encoding, files, and other operations.

## 4. String Functions

String functions help manipulate text values.

### A. upper()

Converts text into uppercase.

```hcl
locals {
  environment = upper("development")
}
```

Result:

```text
DEVELOPMENT
```

### B. lower()

Converts text into lowercase.

```hcl
locals {
  environment = lower("PRODUCTION")
}
```

Result:

```text
production
```

### C. title()

Converts the first letter of each word to uppercase.

```hcl
locals {
  environment = title("devops engineer")
}
```

Result:

```text
Devops Engineer
```

### D. replace()

Replaces matching text.

```hcl
locals {
  resource_name = replace("devops-practice-rg", "-", "_")
}
```

Result:

```text
devops_practice_rg
```

### E. trimspace()

Removes leading and trailing whitespace.

```hcl
locals {
  name = trimspace("  DevOps  ")
}
```

Result:

```text
DevOps
```

## 5. Numeric Functions

Numeric functions perform mathematical operations.

### A. max()

Returns the highest number.

```hcl
locals {
  maximum = max(10, 20, 30)
}
```

Result:

```text
30
```

### B. min()

Returns the lowest number.

```hcl
locals {
  minimum = min(10, 20, 30)
}
```

Result:

```text
10
```

### C. ceil()

Rounds a number upward to the nearest integer.

```hcl
locals {
  result = ceil(4.2)
}
```

Result:

```text
5
```

### D. floor()

Rounds a number downward to the nearest integer.

```hcl
locals {
  result = floor(4.8)
}
```

Result:

```text
4
```

## 6. Collection Functions

Collection functions work with lists, maps, and sets.

### A. length()

Returns the number of elements.

```hcl
locals {
  regions = ["centralindia", "eastus", "westus"]
  count   = length(local.regions)
}
```

Result:

```text
3
```

### B. contains()

Checks whether a collection contains a particular value.

```hcl
locals {
  environments = ["dev", "testing", "production"]
  is_valid     = contains(local.environments, "dev")
}
```

Result:

```text
true
```

### C. concat()

Combines multiple lists.

```hcl
locals {
  list1 = ["dev", "testing"]
  list2 = ["production"]

  environments = concat(local.list1, local.list2)
}
```

Result:

```text
["dev", "testing", "production"]
```

### D. merge()

Combines multiple maps or objects.

```hcl
locals {
  common_tags = {
    ManagedBy = "Terraform"
  }

  environment_tags = {
    Environment = "Development"
  }

  all_tags = merge(local.common_tags, local.environment_tags)
}
```

Result:

```hcl
{
  ManagedBy   = "Terraform"
  Environment = "Development"
}
```

## 7. Terraform Operators

Operators are used to perform calculations and comparisons.

### Arithmetic Operators

| Operator | Meaning | Example |
|---|---|---|
| `+` | Addition | `10 + 5` |
| `-` | Subtraction | `10 - 5` |
| `*` | Multiplication | `10 * 5` |
| `/` | Division | `10 / 5` |
| `%` | Modulo | `10 % 3` |

### Comparison Operators

| Operator | Meaning |
|---|---|
| `==` | Equal |
| `!=` | Not equal |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal |
| `<=` | Less than or equal |

### Logical Operators

| Operator | Meaning |
|---|---|
| `&&` | Logical AND |
| `||` | Logical OR |
| `!` | Logical NOT |

Example:

```hcl
locals {
  is_production = var.environment == "production"
}
```

## 8. Conditional Expressions

Conditional expressions allow Terraform to select values based on conditions.

Syntax:

```hcl
condition ? true_value : false_value
```

Example:

```hcl
variable "environment" {
  type    = string
  default = "dev"
}

locals {
  vm_size = var.environment == "production" ? "Standard_D2s_v5" : "Standard_B1s"
}
```

Explanation:

- If environment is `production`, Terraform selects `Standard_D2s_v5`.
- Otherwise, it selects `Standard_B1s`.

## 9. Terraform for Expressions

For expressions allow us to transform elements in a collection.

Example:

```hcl
variable "environments" {
  type    = list(string)
  default = ["dev", "testing", "production"]
}

locals {
  uppercase_environments = [
    for environment in var.environments : upper(environment)
  ]
}
```

Result:

```text
["DEV", "TESTING", "PRODUCTION"]
```

## 10. Dynamic Blocks

Dynamic blocks generate repeated nested configuration blocks based on collections.

Example:

```hcl
variable "ports" {
  type    = list(number)
  default = [80, 443]
}

resource "azurerm_network_security_group" "example" {
  name                = "devops-nsg"
  location            = "Central India"
  resource_group_name = "devops-rg"

  dynamic "security_rule" {
    for_each = var.ports

    content {
      name                       = "allow-${security_rule.value}"
      priority                   = security_rule.value == 80 ? 100 : 110
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = tostring(security_rule.value)
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
}
```

This is an illustrative example. A real deployment should use restrictive source address ranges and carefully designed security rules rather than allowing inbound traffic from everywhere.

## 11. for_each Meta-Argument

`for_each` allows Terraform to create multiple instances of a resource from a map or set of strings.

Example:

```hcl
variable "resource_groups" {
  type = map(string)

  default = {
    dev     = "Central India"
    testing = "Central India"
  }
}

resource "azurerm_resource_group" "example" {
  for_each = var.resource_groups

  name     = "devops-${each.key}-rg"
  location = each.value
}
```

Terraform creates one Resource Group for each map entry.

## 12. count Meta-Argument

`count` allows Terraform to create multiple instances of a resource.

Example:

```hcl
variable "resource_group_count" {
  type    = number
  default = 2
}

resource "azurerm_resource_group" "example" {
  count = var.resource_group_count

  name     = "devops-rg-${count.index}"
  location = "Central India"
}
```

Terraform creates two Resource Groups with different names.

## 13. count vs for_each

| count | for_each |
|---|---|
| Uses a numeric count | Uses a map or set |
| References instances using numeric indexes | References instances using keys |
| Useful for simple repeated resources | Useful for resources with distinct identities |
| Removing an earlier list item can shift indexes | Stable keys generally make changes easier to manage |

Example references:

```hcl
azurerm_resource_group.example[0]
```

```hcl
azurerm_resource_group.example["dev"]
```

## 14. Terraform Locals

Locals are named expressions used to simplify and reuse values within a module.

Example:

```hcl
locals {
  project_name = "devops"
  environment  = "production"

  resource_group_name = "${local.project_name}-${local.environment}-rg"
}
```

Reference a local value using:

```hcl
local.resource_group_name
```

## 15. Real-World DevOps Use Case

Suppose a company needs separate Azure Resource Groups for development, testing, and production.

Using Terraform functions and expressions, we can:

- Generate resource names dynamically.
- Apply common tags.
- Select different VM sizes based on environment.
- Create multiple resources using `for_each`.
- Avoid repeating configuration.

This makes infrastructure code more flexible and maintainable.

## 16. Interview Questions and Answers

**Q1. What are Terraform Functions?**

Functions are built-in operations used to manipulate values and collections.

**Q2. What are Terraform Expressions?**

Expressions combine values, variables, operators, and functions to produce results.

**Q3. What is the purpose of `upper()`?**

It converts a string to uppercase.

**Q4. What does `length()` do?**

It returns the number of elements in a collection or the number of characters in a string.

**Q5. What is a Conditional Expression?**

It selects a value based on whether a condition is true or false.

**Q6. What is a for expression?**

It transforms elements of a collection into a new collection.

**Q7. What is a Dynamic Block?**

It generates repeated nested configuration blocks from a collection.

**Q8. What is the difference between `count` and `for_each`?**

`count` uses numeric indexes, while `for_each` uses map keys or set elements to identify instances.

**Q9. What are Terraform Locals?**

Locals are named expressions used to simplify and reuse values within a module.

**Q10. Why are Terraform Functions useful?**

They reduce hardcoding, simplify expressions, and help create dynamic infrastructure configurations.

---

## 17. Key Takeaways

- Functions manipulate and transform values.
- Expressions calculate configuration values.
- Conditional expressions support decision-making.
- For expressions transform collections.
- Dynamic blocks generate repeated nested blocks.
- `count` and `for
