# Terraform Workspaces and Environments

## 1. Introduction

In real-world DevOps projects, applications are deployed into multiple environments.

Common environments include:

- Development (Dev)
- Testing (Test)
- Staging
- Production (Prod)

Terraform Workspaces help manage multiple state instances using the same Terraform configuration.

They allow teams to manage different infrastructure environments while reusing code.

## 2. What is a Terraform Workspace?

A Terraform Workspace is an independent state instance associated with a Terraform configuration.

Each workspace maintains its own Terraform state.

For example:

```text
Terraform Project
      |
      ├── default
      ├── dev
      ├── test
      └── prod
```

Each workspace can track a different set of infrastructure resources.

**Important:** Workspaces do not automatically create isolated Azure subscriptions, Resource Groups, permissions, or security boundaries.

## 3. Default Workspace

Terraform automatically creates a workspace named:

```text
default
```

Check the current workspace:

```bash
terraform workspace show
```

List all workspaces:

```bash
terraform workspace list
```

## 4. Create Terraform Workspaces

Create a Development workspace:

```bash
terraform workspace new dev
```

Create a Testing workspace:

```bash
terraform workspace new test
```

Create a Production workspace:

```bash
terraform workspace new prod
```

List all workspaces:

```bash
terraform workspace list
```

Example output:

```text
  default
* dev
  prod
  test
```

The `*` symbol indicates the currently selected workspace.

## 5. Switch Between Workspaces

Switch to Development:

```bash
terraform workspace select dev
```

Switch to Testing:

```bash
terraform workspace select test
```

Switch to Production:

```bash
terraform workspace select prod
```

Verify:

```bash
terraform workspace show
```

## 6. Use Workspace Name in Terraform Configuration

Terraform provides a built-in expression:

```hcl
terraform.workspace
```

It returns the name of the currently selected workspace.

Example:

```hcl
resource "azurerm_resource_group" "example" {
  name = "terraform-${terraform.workspace}-rg"

  location = "Central India"

  tags = {
    Environment = terraform.workspace
    ManagedBy   = "Terraform"
  }
}
```

When the workspace is `dev`, the Resource Group name becomes:

```text
terraform-dev-rg
```

When the workspace is `test`, it becomes:

```text
terraform-test-rg
```

When the workspace is `prod`, it becomes:

```text
terraform-prod-rg
```

## 7. Environment-Specific Variables

Different environments may require different configuration values.

For example:

| Environment | VM Size | Environment |
|---|---|---|
| Dev | Standard_B1s | Development |
| Test | Standard_B2s | Testing |
| Prod | Standard_D2s_v5 | Production |

Create a `terraform.tfvars` file or use environment-specific variable files.

Example:

```text
environments/
├── dev.tfvars
├── test.tfvars
└── prod.tfvars
```

Development configuration:

```hcl
environment  = "dev"
location     = "Central India"
resource_group_name = "dev-rg"
```

Production configuration:

```hcl
environment  = "prod"
location     = "Central India"
resource_group_name = "prod-rg"
```

Example variable declaration:

```hcl
variable "environment" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}
```

Apply Development configuration:

```bash
terraform workspace select dev

terraform plan -var-file="environments/dev.tfvars"
```

Apply Production configuration:

```bash
terraform workspace select prod

terraform plan -var-file="environments/prod.tfvars"
```

Always review the plan before running `terraform apply`.

## 8. Workspace State Storage

With the local backend, Terraform stores workspace state in separate locations.

Example:

```text
terraform.tfstate.d/
    |
    ├── dev/
    │    └── terraform.tfstate
    |
    ├── test/
    │    └── terraform.tfstate
    |
    └── prod/
         └── terraform.tfstate
```

With a remote backend, workspace state storage follows the backend's workspace implementation.

For the AzureRM backend, non-default workspaces use workspace-specific state blob paths.

## 9. Terraform Workspace Commands

| Command | Purpose |
|---|---|
| `terraform workspace list` | List workspaces |
| `terraform workspace show` | Show current workspace |
| `terraform workspace new dev` | Create workspace |
| `terraform workspace select dev` | Switch workspace |
| `terraform workspace delete dev` | Delete workspace |

**Warning:** Terraform does not allow deleting the currently selected workspace or a workspace that still has managed resources in its state. Review state and resources before deleting any workspace.

## 10. Workspaces vs Separate Environment Directories

Terraform Workspaces are not always the best choice for every environment.

Two common approaches are:

### Approach A: Terraform Workspaces

```text
terraform-project/
├── main.tf
├── variables.tf
├── outputs.tf
└── providers.tf
```

Use separate workspaces for different state instances.

Advantages:

- Reuse the same configuration.
- Simple environment switching.
- Less configuration duplication.

Limitations:

- Same configuration is shared.
- Environment isolation is limited.
- Different access permissions are harder to manage through workspaces alone.

### Approach B: Separate Environment Directories

```text
terraform-project/
├── modules/
│   ├── network/
│   └── compute/
│
└── environments/
    ├── dev/
    │   ├── main.tf
    │   └── terraform.tfvars
    │
    ├── test/
    │   ├── main.tf
    │   └── terraform.tfvars
    │
    └── prod/
        ├── main.tf
        └── terraform.tfvars
```

Advantages:

- Clear separation of configurations.
- Different backend configurations.
- Easier environment-specific customization.
- Better control over production deployments.

## 11. Workspaces vs Separate State Files

| Feature | Workspaces | Separate State Files |
|---|---|---|
| State separation | Yes | Yes |
| Same configuration | Usually | Optional |
| Different backend configuration | Limited within one configuration | Easier |
| Environment-specific access control | Not automatic | Easier to organize |
| Production isolation | Not sufficient alone | Can be stronger with separate identities and permissions |

For important production environments, separate configurations, state locations, and access permissions are often a better approach.

## 12. Real-World DevOps Use Case

Suppose a company manages an application on Azure.

The company requires three environments:

- Development
- Testing
- Production

A DevOps Engineer can use Terraform to:

1. Reuse infrastructure modules.
2. Maintain environment-specific variables.
3. Store each environment's state separately.
4. Apply changes to Development first.
5. Validate changes in Testing.
6. Deploy approved changes to Production.

Production deployment should use restricted permissions and an approval process.

## 13. Best Practices

- Keep Development, Testing, and Production state separate.
- Use consistent naming conventions.
- Use Terraform modules to reuse infrastructure code.
- Keep environment-specific values in variable files.
- Never store passwords or secrets in plain text variable files.
- Protect Production state with strict access controls.
- Review plans before applying changes.
- Use separate identities and permissions for sensitive environments.
- Do not assume workspaces provide security isolation.
- Monitor cloud costs in every environment.

## 14. Interview Questions and Answers

**Q1. What is a Terraform Workspace?**

A Terraform Workspace is an independent state instance associated with the same Terraform configuration.

**Q2. What is the default Terraform Workspace?**

`default`

**Q3. How do you list all Terraform Workspaces?**

```bash
terraform workspace list
```

**Q4. How do you create a workspace?**

```bash
terraform workspace new dev
```

**Q5. How do you switch workspaces?**

```bash
terraform workspace select dev
```

**Q6. What is `terraform.workspace`?**

It is a built-in Terraform expression that returns the currently selected workspace name.

**Q7. Do Terraform Workspaces provide complete environment isolation?**

No. They separate state instances but do not automatically isolate subscriptions, permissions, infrastructure, or security boundaries.

**Q8. What is the difference between Workspaces and separate environment directories?**

Workspaces use the same configuration with separate state instances. Separate directories can maintain different configurations and backend settings for each environment.

**Q9. Which approach is suitable for Production?**

For critical production environments, separate configurations, state storage, and access permissions often provide better isolation.

**Q10. Can Terraform modules be reused across environments?**

Yes. Modules allow teams to reuse infrastructure configuration across Development, Testing, and Production.

## 15. Key Takeaways

- Terraform Workspaces maintain separate state instances.
- The default workspace is named `default`.
- `terraform.workspace` identifies the active workspace.
- Environment-specific variables help customize deployments.
- Separate environment directories offer more configuration flexibility.
- Workspaces alone do not provide security isolation.
- Production infrastructure needs stricter access control.

**Conclusion:** Terraform Workspaces and environment-based configuration help DevOps Engineers manage infrastructure across Development, Testing, and Production environments.
