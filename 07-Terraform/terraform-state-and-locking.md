# Terraform State and State Locking

## 1. Introduction

Terraform State is an important component of Terraform.

It stores information about the infrastructure managed by Terraform.

Terraform uses the state file to map resources defined in configuration files to real infrastructure.

Default state file:

```text
terraform.tfstate
```

## 2. What is Terraform State?

Terraform State is a data file that maintains information about resources managed by Terraform.

For example, suppose Terraform creates:

- Azure Resource Group
- Azure Virtual Network
- Azure Storage Account

Terraform records information about these resources in its state.

When configuration changes, Terraform uses the state and refreshes information from the infrastructure to determine what changes are required.

## 3. Why Does Terraform Need State?

Terraform State helps Terraform:

- Track managed infrastructure.
- Map configuration to real resources.
- Identify existing resources.
- Calculate infrastructure changes.
- Understand resource dependencies.
- Manage resource updates and deletions.
- Support team-based infrastructure management.

## 4. How Terraform State Works

Consider the following workflow:

```text
Terraform Configuration
          |
          v
     terraform plan
          |
          v
   Terraform State
          |
          v
   Provider Refresh
          |
          v
   Execution Plan
          |
          v
    terraform apply
          |
          v
  Updated Infrastructure
          |
          v
   Updated State File
```

Terraform compares the desired configuration with the state and available infrastructure information to determine the required changes.

## 5. Understanding terraform.tfstate

The default local state file is:

```text
terraform.tfstate
```

It is a JSON file containing information about managed infrastructure.

It may contain:

- Resource IDs
- Resource attributes
- Provider information
- Dependency information
- Sensitive values

Example simplified state structure:

```json
{
  "version": 4,
  "terraform_version": "1.x",
  "resources": []
}
```

This is only an illustrative example, not a complete Terraform state file.

**Important:** Never manually edit the state JSON unless you fully understand the consequences. Use Terraform state commands for supported state operations.

## 6. Local State vs Remote State

Terraform supports local and remote state storage.

### A. Local State

Local state is stored on the machine where Terraform is executed.

Default location:

```text
terraform.tfstate
```

Advantages:

- Simple to configure.
- Suitable for basic learning.
- No remote storage setup required.

Disadvantages:

- Difficult to share safely with a team.
- Can be lost if the working directory is deleted.
- Concurrent operations can cause conflicts if not coordinated.

### B. Remote State

Remote State stores Terraform state in a remote storage system.

Examples:

- Azure Storage
- Amazon S3
- Google Cloud Storage
- Terraform Cloud

Advantages:

- Centralized state management.
- Easier collaboration.
- Supports team workflows.
- Can provide state locking depending on the backend.

## 7. Terraform State Locking

State Locking prevents multiple Terraform operations from modifying the same state simultaneously when the backend supports locking.

### Example Problem

Suppose two DevOps Engineers work on the same Terraform project.

- Engineer A runs `terraform apply`.
- Engineer B also runs `terraform apply`.
- Both operations attempt to modify the same state.

Without appropriate coordination, conflicting operations may cause state consistency problems.

State locking helps prevent simultaneous state modifications.

### State Locking Workflow

```text
       Engineer A
            |
            v
      terraform apply
            |
            v
       Acquire Lock
            |
            v
     Modify Infrastructure
            |
            v
       Update State
            |
            v
        Release Lock


       Engineer B
            |
            v
      terraform apply
            |
            v
       Wait for Lock
            |
            v
      Continue After
       Lock Release
```

The exact locking behavior depends on the backend.

## 8. Azure Remote Backend

For Azure projects, Terraform supports the AzureRM backend.

It stores Terraform state in an Azure Storage Account.

Example configuration:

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

### Explanation

| Argument | Purpose |
|---|---|
| `resource_group_name` | Azure Resource Group containing the storage account |
| `storage_account_name` | Azure Storage Account name |
| `container_name` | Blob container for state |
| `key` | State file name within the container |

The example assumes that the required Azure Storage resources already exist.

Azure authentication and appropriate storage data permissions are also required.

## 9. Terraform State Commands

Terraform provides commands to inspect and manage state.

### A. List Resources

```bash
terraform state list
```

Displays resources recorded in the current state.

### B. Show Resource Details

```bash
terraform state show azurerm_resource_group.example
```

Displays details of a specific resource.

### C. Move Resource Address

```bash
terraform state mv \
  azurerm_resource_group.old \
  azurerm_resource_group.new
```

Changes a resource address in Terraform State.

### D. Remove Resource from State

```bash
terraform state rm azurerm_resource_group.example
```

Removes the resource from Terraform State without deleting the actual infrastructure.

### E. Pull Remote State

```bash
terraform state pull
```

Retrieves the current state from the configured backend and writes it to standard output.

**Security Warning:** State output may contain sensitive information. Do not publish it or share it publicly.

## 10. Terraform State Backup

State files are important and should be protected.

Best practices:

- Enable secure remote state storage.
- Restrict access to state files.
- Enable storage versioning where appropriate.
- Maintain recovery procedures.
- Avoid manual state modifications.
- Never commit state files to public GitHub repositories.
- Use secure authentication.

## 11. Terraform State and GitHub

Terraform state files should generally not be committed to Git.

Recommended `.gitignore` entries:

```gitignore
# Terraform working directory
.terraform/

# Terraform state files
*.tfstate
*.tfstate.*

# Terraform crash logs
crash.log
crash.*.log

# Variable files that may contain secrets
*.tfvars
*.tfvars.json

# Override files
override.tf
override.tf.json
*_override.tf
*_override.tf.json
```

**Important:** Keep `.terraform.lock.hcl` in Git. It helps maintain consistent provider versions.

The `.tfvars` rule is a precaution; commit only variable files that are reviewed and contain no sensitive information.

## 12. State Locking Best Practices

- Use a remote backend for team environments.
- Use a backend that supports state locking.
- Do not disable locking to bypass conflicts.
- Avoid running concurrent operations against the same state.
- Use appropriate access permissions.
- Keep Terraform state protected.
- Investigate lock errors before taking action.
- Use `force-unlock` only when you have confirmed that the lock is stale and no Terraform operation is still running.

### Force Unlock Command

```bash
terraform force-unlock LOCK_ID
```

This command should be used cautiously because removing an active lock can allow conflicting operations.

## 13. Real-World DevOps Use Case

Suppose a company manages Azure infrastructure using Terraform.

The team has:

- Three DevOps Engineers
- One Azure Storage Account for remote state
- One shared Terraform project

All engineers use the same remote backend.

When one engineer runs Terraform Apply, the backend's locking mechanism prevents another operation from modifying the same state simultaneously.

This improves coordination and reduces the risk of conflicting state updates.

## 14. Interview Questions and Answers

**Q1. What is Terraform State?**

Terraform State tracks the infrastructure managed by Terraform and maps configuration resources to real infrastructure.

**Q2. What is the default Terraform state file?**

`terraform.tfstate`

**Q3. Why does Terraform need a state file?**

It helps Terraform track resources, compare configuration with managed infrastructure, and calculate changes.

**Q4. What is Remote State?**

Remote State stores Terraform state in a remote storage system instead of a local file.

**Q5. What is State Locking?**

State Locking prevents conflicting simultaneous operations on the same state when supported by the backend.

**Q6. What is the AzureRM Backend?**

It is a Terraform backend that stores state in Azure Blob Storage.

**Q7. What does `terraform state list` do?**

It lists the resources recorded in the current Terraform state.

**Q8. What does `terraform state rm` do?**

It removes a resource from Terraform State without deleting the actual infrastructure.

**Q9. Why should state files not be committed to GitHub?**

They may contain sensitive information and infrastructure details.

**Q10. What is `terraform force-unlock`?**

It removes a state lock when an operation has left a stale lock. It must be used carefully.

---

## 15. Key Takeaways

- Terraform State tracks managed infrastructure.
- Local State is stored in the working directory.
- Remote State supports centralized team management.
- State Locking helps prevent conflicting operations.
- Azure Blob Storage can be used for remote state.
- State files must be protected because they may contain sensitive data.

**Conclusion:** Terraform State and State Locking are essential for reliable infrastructure management, especially when multiple DevOps Engineers work on shared cloud infrastructure.
