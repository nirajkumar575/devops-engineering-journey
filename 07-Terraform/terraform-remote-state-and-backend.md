# Terraform Remote State and Backend

## 1. Introduction

Terraform uses a state file to track the infrastructure it manages.

By default, Terraform stores this file locally as:

```text
terraform.tfstate
```

When multiple DevOps Engineers work on the same infrastructure, keeping state only on one person's machine creates problems.

Terraform Remote State solves this problem by storing the state file in a shared remote storage location.

## 2. What is Terraform State?

Terraform State is a file that stores information about the infrastructure managed by Terraform.

It helps Terraform understand:

- Which resources already exist.
- Which resources Terraform manages.
- Resource IDs and attributes.
- Dependencies between resources.
- Changes required to reach the desired configuration.

Example:

```text
terraform.tfstate
```

**Important:** Terraform state can contain sensitive information. Never commit it to a public GitHub repository.

## 3. What is a Terraform Backend?

A Backend defines where Terraform stores its state data.

Terraform supports different backends, including:

- Local Backend
- AzureRM Backend
- Amazon S3 Backend
- Google Cloud Storage Backend
- HCP Terraform

The local backend is used by default.

A remote backend stores state outside the local working directory.

## 4. Local State vs Remote State

| Local State | Remote State |
|---|---|
| Stored on local machine | Stored remotely |
| Difficult to share safely | Shared access can be configured |
| Risk of losing local state | Can use remote storage durability |
| Team collaboration is difficult | Better for team collaboration |
| Local file access controls | Cloud access controls |

## 5. What is Azure Storage Backend?

Azure Storage can be used to store Terraform state remotely.

Terraform's AzureRM backend stores state in an Azure Blob Storage container.

Components required:

1. Azure Storage Account
2. Blob Container
3. Terraform State File
4. Authentication and access permissions

Example structure:

```text
Azure Storage Account
    |
    └── Blob Container
          |
          └── terraform.tfstate
```

## 6. Create Azure Storage Resources

Before configuring the backend, create a Storage Account and Blob Container.

These resources must exist before Terraform initializes the AzureRM backend.

You can create them using the Azure Portal or Azure CLI.

Example Azure CLI commands:

```bash
az group create \
  --name terraform-state-rg \
  --location centralindia
```

Create a Storage Account name that is globally unique:

```bash
az storage account create \
  --name YOUR_UNIQUE_STORAGE_NAME \
  --resource-group terraform-state-rg \
  --location centralindia \
  --sku Standard_LRS \
  --kind StorageV2
```

Create a Blob Container:

```bash
az storage container create \
  --name tfstate \
  --account-name YOUR_UNIQUE_STORAGE_NAME \
  --auth-mode login
```

The authenticated identity needs the appropriate Azure permissions to create and manage these resources.

## 7. Configure AzureRM Backend

Create a file named `backend.tf`.

Example:

```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "terraform-state-rg"
    storage_account_name = "YOUR_UNIQUE_STORAGE_NAME"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
    use_azuread_auth     = true
  }
}
```

### Explanation

| Argument | Purpose |
|---|---|
| `backend "azurerm"` | Configures Azure Storage backend |
| `resource_group_name` | Resource Group containing Storage Account |
| `storage_account_name` | Azure Storage Account name |
| `container_name` | Blob Container name |
| `key` | Name of the state blob |
| `use_azuread_auth` | Uses Microsoft Entra ID authentication |

For Azure AD authentication, use an identity with appropriate Blob data permissions, such as Storage Blob Data Contributor, scoped as narrowly as practical.

## 8. Initialize Remote Backend

Run:

```bash
terraform init
```

Terraform initializes the AzureRM backend.

If Terraform already has a local state file, it may ask whether you want to migrate the state to the new backend.

For an existing project, review the migration prompt carefully and back up the existing state first.

Do not delete the original state until migration has been verified.

## 9. Verify Remote State

After successful initialization:

1. Open Azure Portal.
2. Navigate to the Storage Account.
3. Open Data Storage.
4. Select Containers.
5. Open the `tfstate` container.
6. Verify the state blob.

The state file should be stored remotely rather than as the active local state file.

## 10. What is State Locking?

State locking prevents multiple Terraform operations from modifying the same state simultaneously when the backend supports locking.

For example:

- Engineer A starts `terraform apply`.
- Engineer B tries to run another state-changing operation.
- Terraform prevents conflicting operations while the state is locked.

This helps avoid state corruption and conflicting infrastructure changes.

AzureRM backend supports state locking using Azure Blob Storage mechanisms.

Do not manually modify or delete lock information while an operation is running.

## 11. Remote State Best Practices

- Use remote state for shared infrastructure projects.
- Restrict access to the Storage Account and Blob Container.
- Use Microsoft Entra ID authentication.
- Enable appropriate Storage Account protections and recovery options.
- Keep state files out of GitHub.
- Use separate state keys for different environments.
- Avoid sharing production state with unrelated projects.
- Back up state and test recovery procedures.
- Review access permissions regularly.
- Never manually edit Terraform state unless following a documented recovery procedure.

## 12. Environment-Based State Files

Different environments should use separate state files.

Example:

```text
Azure Storage Account
    |
    └── tfstate
          |
          ├── dev.terraform.tfstate
          ├── test.terraform.tfstate
          └── prod.terraform.tfstate
```

In the backend configuration, change the `key` value for each environment.

This helps keep development, testing, and production state separate.

## 13. Common Backend Commands

Initialize Terraform:

```bash
terraform init
```

Reconfigure the backend:

```bash
terraform init -reconfigure
```

Migrate existing state:

```bash
terraform init -migrate-state
```

Display Terraform state resources:

```bash
terraform state list
```

Show a particular resource:

```bash
terraform state show RESOURCE_ADDRESS
```

**Important:** `-reconfigure` and `-migrate-state` have different purposes. Understand the existing state and backend before using either command.

## 14. Common Errors and Troubleshooting

### Error 1: Storage Account Not Found

Possible reasons:

- Incorrect Storage Account name.
- Wrong Resource Group.
- Storage Account does not exist.
- Incorrect subscription selected.

Verify:

```bash
az account show
```

### Error 2: Authorization Failed

Possible reasons:

- Missing Azure RBAC permissions.
- Incorrect authentication.
- Missing Blob data-plane permissions.

Check the identity and its assigned roles.

### Error 3: State Lock Error

Possible reasons:

- Another Terraform operation is running.
- A previous operation did not finish cleanly.

Verify that no operation is active before attempting lock recovery.

### Error 4: Backend Configuration Changed

Run:

```bash
terraform init -reconfigure
```

Use this only when you intentionally want Terraform to initialize using the current backend configuration without migrating the previous state.

## 15. Real-World DevOps Use Case

Suppose five DevOps Engineers manage the same Azure infrastructure.

If each engineer maintains a separate local state file, Terraform may not have a consistent view of the infrastructure.

Using Azure Storage as a remote backend provides:

1. Shared state storage.
2. Centralized access control.
3. State locking.
4. Better team collaboration.
5. Environment-based state separation.

This is a common pattern in enterprise Terraform projects.

## 16. Interview Questions and Answers

**Q1. What is Terraform State?**

Terraform State tracks the infrastructure resources managed by Terraform.

**Q2. What is a Backend in Terraform?**

A Backend defines where Terraform stores its state.

**Q3. What is Remote State?**

Remote State stores Terraform state outside the local machine.

**Q4. Why do we use Remote State?**

To support team collaboration, centralized storage, and shared infrastructure management.

**Q5. Which Azure service is commonly used for Terraform Remote State?**

Azure Blob Storage.

**Q6. What is State Locking?**

State Locking prevents conflicting Terraform operations from modifying the same state simultaneously.

**Q7. What is the AzureRM Backend?**

It is the Terraform backend that stores state in Azure Blob Storage.

**Q8. What is the purpose of the `key` argument?**

It identifies the state blob name and path in the container.

**Q9. Should Terraform State be committed to GitHub?**

No. State can contain sensitive information and should be stored securely.

**Q10. What is the difference between `terraform init -reconfigure` and `terraform init -migrate-state`?**

`-reconfigure` initializes the configured backend without migrating the previous state. `-migrate-state` attempts to migrate existing state to the newly configured backend.

## 17. Key Takeaways

- Terraform State tracks managed infrastructure.
- A Backend defines state storage.
- Remote State supports team collaboration.
- Azure Blob Storage is commonly used for Azure-based Terraform projects.
- State locking helps prevent conflicting operations.
- State files must be protected because they can contain sensitive data.
- Different environments should use separate state files.

**Conclusion:** Terraform Remote State and Azure Storage Backend are important for managing shared infrastructure safely in real-world DevOps environments.
