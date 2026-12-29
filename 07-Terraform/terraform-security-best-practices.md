# Terraform Security Best Practices

## 1. Introduction

Terraform is widely used to automate cloud infrastructure.

Security is important because Terraform configurations can manage sensitive resources such as:

- Virtual Machines
- Storage Accounts
- Databases
- Virtual Networks
- Network Security Groups
- Identity and Access Management
- Cloud Credentials

A security mistake in Terraform can expose sensitive information or create vulnerable infrastructure.

DevOps Engineers must follow security best practices throughout the Infrastructure as Code lifecycle.

## 2. Protect Terraform State Files

Terraform State stores information about managed infrastructure.

The default state file is:

```text
terraform.tfstate
```

It may contain sensitive information such as:

- Database credentials
- Resource attributes
- Connection information
- Infrastructure configuration details

### Best Practices

- Never commit Terraform State files to GitHub.
- Use a secure remote backend.
- Restrict access to state storage.
- Enable appropriate encryption and recovery protections.
- Use separate state files for different environments.
- Avoid manually editing state files.

Example `.gitignore`:

```gitignore
.terraform/
*.tfstate
*.tfstate.*
*.tfplan
crash.log
crash.*.log
```

Keep `.terraform.lock.hcl` in Git because it records selected provider versions and checksums.

## 3. Never Hardcode Secrets

Avoid storing passwords, API keys, and client secrets directly in Terraform files.

**Insecure example:**

```hcl
provider "azurerm" {
  features {}

  client_secret = "my-secret-password"
}
```

This is dangerous because secrets can accidentally be committed to source control.

### Better Approach

Use secure authentication mechanisms such as:

- Managed Identity
- Workload Identity Federation
- Azure CLI Authentication
- Secure CI/CD environment variables
- Azure Key Vault

Prefer short-lived identity-based authentication where supported.

## 4. Use Terraform Sensitive Variables

Terraform supports marking variables as sensitive.

Example:

```hcl
variable "database_password" {
  description = "Database administrator password"
  type        = string
  sensitive   = true
}
```

Sensitive outputs can also be marked:

```hcl
output "database_password" {
  value     = var.database_password
  sensitive = true
}
```

The `sensitive` argument helps hide values in normal Terraform CLI output.

**Important:** It does not encrypt or remove the secret from Terraform State. The state file must still be protected.

## 5. Use Azure Key Vault

Azure Key Vault is a service for securely storing and managing secrets, keys, and certificates.

<text>Common use cases:</text>

- Database passwords
- Application secrets
- API keys
- Certificates
- Encryption keys

Example Azure CLI command:

```bash
az keyvault create \
  --name YOUR_UNIQUE_KEYVAULT_NAME \
  --resource-group YOUR_RESOURCE_GROUP \
  --location centralindia
```

Terraform can integrate with Azure Key Vault to retrieve secrets when required.

Use identity-based access and restrict permissions.

Avoid exposing secret values through Terraform outputs or logs.

## 6. Use Least Privilege Access

Least Privilege means giving users and applications only the permissions they need.

For example:

A Terraform automation identity that only manages a particular Resource Group should not automatically receive Owner permissions across the entire subscription.

### Azure RBAC Best Practices

- Assign only required roles.
- Prefer Resource Group-level permissions where possible.
- Avoid unnecessary Owner permissions.
- Use separate identities for Dev and Production.
- Review role assignments regularly.
- Remove unused access.

Common Azure roles include:

| Role | Purpose |
|---|---|
| Reader | View resources |
| Contributor | Manage resources, but cannot grant access |
| Owner | Manage resources and assign access |
| Storage Blob Data Contributor | Read, write, and delete blob data |

Select roles according to the actual Terraform operations required.

## 7. Secure Provider Authentication

Terraform must authenticate with cloud providers.

For Azure, common authentication methods include:

### Azure CLI

Useful for interactive learning.

```bash
az login
az account show
```

### Managed Identity

Useful when Terraform runs on a supported Azure resource with an assigned identity.

### Workload Identity Federation

Useful for GitHub Actions and other CI/CD platforms.

It avoids storing long-lived client secrets.

### Service Principal

Can be used for automation, but credentials must be stored securely and rotated when necessary.

## 8. Protect Terraform Plan Files

Terraform plan files may contain sensitive configuration values.

Example:

```bash
terraform plan -out=tfplan
```

Apply the saved plan:

```bash
terraform apply tfplan
```

### Security Recommendations

- Do not commit plan files to GitHub.
- Restrict access to generated plan artifacts.
- Use short retention periods for CI/CD artifacts.
- Avoid sharing plan files publicly.
- Protect pipeline logs.

Add this to `.gitignore`:

```gitignore
*.tfplan
tfplan
```

## 9. Use Secure Network Configurations

Terraform can create Azure networking resources.

Examples:

- Virtual Networks
- Subnets
- Network Security Groups
- Private Endpoints
- Application Gateways

Security best practices:

- Avoid exposing management ports to the entire internet.
- Restrict inbound traffic to trusted source ranges.
- Use private connectivity where appropriate.
- Apply Network Security Groups.
- Avoid unnecessary public IP addresses.
- Enable HTTPS for application traffic.
- Review network rules before deployment.

Example of a restricted NSG rule:

```hcl
resource "azurerm_network_security_rule" "ssh" {
  name                        = "Allow-SSH-Trusted-IP"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "203.0.113.10/32"
  destination_address_prefix = "*"

  resource_group_name         = azurerm_resource_group.example.name
  network_security_group_name = azurerm_network_security_group.example.name
}
```

Replace the example source IP with an approved trusted IP range before deployment. Never use unrestricted SSH or RDP access in production.

## 10. Use Terraform Security Scanning Tools

Security scanning tools can detect configuration problems before deployment.

Common tools:

### Checkov

Checks Infrastructure as Code against security policies.

### tfsec

Historically used for Terraform security scanning; its capabilities have been incorporated into Trivy.

### Trivy

Scans Infrastructure as Code and other artifacts for security issues.

### TFLint

Checks Terraform code for errors and best-practice issues.

Example Trivy command:

```bash
trivy config .
```

Example TFLint command:

```bash
tflint --init
tflint
```

Run security checks as part of CI/CD pipelines.

## 11. Secure Terraform CI/CD Pipelines

Terraform pipelines should include security checks before infrastructure deployment.

Example workflow:

```text
Developer
    |
    v
Git Repository
    |
    v
Terraform Format
    |
    v
Terraform Validate
    |
    v
Security Scan
    |
    v
Terraform Plan
    |
    v
Approval
    |
    v
Terraform Apply
    |
    v
Azure Infrastructure
```

### CI/CD Security Best Practices

- Use Workload Identity Federation where supported.
- Avoid hardcoded secrets.
- Protect Production branches.
- Require approval for Production deployments.
- Restrict pipeline permissions.
- Secure pipeline artifacts.
- Scan Terraform configuration.
- Review infrastructure plans before applying.

## 12. Separate Dev and Production Security

Development and Production environments should not automatically share the same permissions.

Example:

| Security Area | Development | Production |
|---|---|---|
| Access | Development team | Restricted team |
| Permissions | Limited | Strictly controlled |
| Approval | May be optional | Required |
| State storage | Separate | Separate and protected |
| Credentials | Dev identity | Production identity |
| Deployment | Frequent | Controlled |

Use separate subscriptions or other appropriate isolation boundaries when required by the organization's security architecture.

## 13. Terraform Security Checklist

Before deploying infrastructure, verify:

- [ ] No hardcoded passwords or API keys.
- [ ] Terraform State is protected.
- [ ] State files are not committed to GitHub.
- [ ] `.terraform.lock.hcl` is committed.
- [ ] Azure RBAC permissions follow Least Privilege.
- [ ] Secure authentication is configured.
- [ ] Network rules are restricted.
- [ ] Public access is disabled where unnecessary.
- [ ] Terraform configuration is scanned.
- [ ] Production deployment requires approval.
- [ ] Terraform plan is reviewed.
- [ ] Secrets are not exposed in logs or outputs.

## 14. Real-World DevOps Use Case

Suppose a company uses Terraform to deploy an Azure application.

The infrastructure includes:

- Azure Virtual Network
- Azure Virtual Machines
- Azure SQL Database
- Azure Storage Account
- Azure Key Vault

A DevOps Engineer should:

1. Authenticate using a secure identity.
2. Use least-privilege Azure RBAC permissions.
3. Store Terraform State in a protected remote backend.
4. Retrieve application secrets securely.
5. Restrict network access.
6. Scan Terraform configurations.
7. Review the Terraform plan.
8. Deploy Production infrastructure only after approval.

This reduces security risks in automated infrastructure management.

## 15. Interview Questions and Answers

**Q1. Why is Terraform State sensitive?**

It can contain infrastructure details and sensitive values.

