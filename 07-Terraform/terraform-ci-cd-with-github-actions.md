# Terraform CI/CD with GitHub Actions

## 1. Introduction

Terraform CI/CD with GitHub Actions automates infrastructure deployment using Infrastructure as Code.

Instead of manually running Terraform commands, DevOps Engineers can create automated workflows.

GitHub Actions can automate:

- Terraform initialization
- Terraform formatting
- Terraform validation
- Terraform security scanning
- Terraform planning
- Terraform deployment
- Infrastructure verification

## 2. What is GitHub Actions?

GitHub Actions is a CI/CD automation platform integrated into GitHub.

It allows developers and DevOps Engineers to automate workflows using YAML files.

Workflow files are stored inside:

```text
.github/workflows/
```

Example:

```text
terraform-project/
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
└── .github/
    └── workflows/
        └── terraform.yml
```

## 3. Terraform CI/CD Workflow

A typical Terraform CI/CD pipeline follows this process:

```text
Developer
    |
    v
GitHub Repository
    |
    v
GitHub Actions Trigger
    |
    v
Terraform Setup
    |
    v
Terraform Init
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

## 4. Prerequisites

Before creating the pipeline, you need:

- GitHub repository
- Terraform configuration files
- Azure subscription
- Azure Resource Group
- Azure Storage Account for remote state
- GitHub Actions workflow
- Secure Azure authentication

The Azure identity used by GitHub Actions must have the permissions required for the intended Terraform operations.

## 5. Configure Azure Authentication

For production CI/CD, prefer Workload Identity Federation.

It allows GitHub Actions to authenticate with Azure without storing a long-lived client secret.

You generally need:

- Azure Application or Service Principal identity
- Azure Tenant ID
- Azure Client ID
- Azure Subscription ID
- Federated Identity Credential
- Appropriate Azure RBAC permissions

Configure the federated credential to trust the intended GitHub repository and branch or GitHub Environment.

Do not give the workflow unnecessary subscription-wide permissions.

## 6. Configure GitHub Repository Variables

Open your GitHub repository.

Navigate to:

```text
Settings
   |
   v
Secrets and variables
   |
   v
Actions
```

Create repository variables:

```text
ARM_CLIENT_ID
ARM_TENANT_ID
ARM_SUBSCRIPTION_ID
```

These values identify the Azure identity and subscription.

They are identifiers, not client secrets.

For sensitive values, use GitHub Secrets.

With Workload Identity Federation, a long-lived `ARM_CLIENT_SECRET` is not required.

For production environments, consider storing environment-specific values in GitHub Environments.

## 7. Create Terraform GitHub Actions Workflow

Create the file:

```text
.github/workflows/terraform.yml
```

Example workflow:

```yaml
name: Terraform CI/CD

on:
  pull_request:
    branches:
      - main

  push:
    branches:
      - main

permissions:
  contents: read
  id-token: write

jobs:
  terraform:
    name: Terraform Validation and Plan
    runs-on: ubuntu-latest

    env:
      ARM_USE_OIDC: true
      ARM_CLIENT_ID: ${{ vars.ARM_CLIENT_ID }}
      ARM_TENANT_ID: ${{ vars.ARM_TENANT_ID }}
      ARM_SUBSCRIPTION_ID: ${{ vars.ARM_SUBSCRIPTION_ID }}

    steps:
      - name: Checkout Repository
        uses: actions/checkout@v4

      - name: Setup Terraform
        uses: hashicorp/setup-terraform@v3

      - name: Azure Login
        uses: azure/login@v2
        with:
          client-id: ${{ vars.ARM_CLIENT_ID }}
          tenant-id: ${{ vars.ARM_TENANT_ID }}
          subscription-id: ${{ vars.ARM_SUBSCRIPTION_ID }}

      - name: Terraform Init
        run: terraform init -input=false

      - name: Terraform Format
        run: terraform fmt -check -recursive

      - name: Terraform Validate
        run: terraform validate

      - name: Terraform Plan
        run: terraform plan -input=false -no-color
```

This workflow performs Terraform validation and planning.

The AzureRM backend must also be configured to authenticate using the appropriate OIDC settings. Backend authentication and provider authentication should both be verified.

The example uses GitHub Actions versions shown above; review and update action versions according to your organization's dependency policy.

## 8. Understand Each Pipeline Step

### Step 1: Checkout Repository

```yaml
- name: Checkout Repository
  uses: actions/checkout@v4
```

Downloads the repository source code into the GitHub Actions runner.

### Step 2: Setup Terraform

```yaml
- name: Setup Terraform
  uses: hashicorp/setup-terraform@v3
```

Installs Terraform CLI in the runner.

### Step 3: Azure Login

```yaml
- name: Azure Login
  uses: azure/login@v2
```

Authenticates GitHub Actions with Azure using the configured federated identity.

### Step 4: Terraform Init

```yaml
- name: Terraform Init
  run: terraform init -input=false
```

Initializes the Terraform working directory and backend.

### Step 5: Terraform Format

```yaml
- name: Terraform Format
  run: terraform fmt -check -recursive
```

Checks whether Terraform configuration files follow standard formatting.

### Step 6: Terraform Validate

```yaml
- name: Terraform Validate
  run: terraform validate
```

Validates Terraform configuration syntax and internal consistency.

### Step 7: Terraform Plan

```yaml
- name: Terraform Plan
  run: terraform plan -input=false -no-color
```

Previews the infrastructure changes Terraform intends to make.

It does not apply those changes.

## 9. Add Terraform Security Scanning

Security scanning helps identify infrastructure misconfigurations.

Example using Trivy:

```yaml
- name: Terraform Security Scan
  uses: aquasecurity/trivy-action@0.28.0
  with:
    scan-type: config
    scan-ref: .
    exit-code: '1'
    severity: HIGH,CRITICAL
```

The scanner can fail the pipeline when it finds issues matching the configured severity levels.

Use approved and maintained action versions in real projects.

## 10. Add Production Approval

Production infrastructure should not be deployed automatically without appropriate controls.

GitHub Environments can require reviewers before a deployment job proceeds.

Example deployment job:

```yaml
  terraform-apply:
    name: Terraform Apply
    needs: terraform
    runs-on: ubuntu-latest

    environment: production

    permissions:
      contents: read
      id-token: write

    steps:
      - name: Checkout Repository
        uses: actions/checkout@v4

      - name: Setup Terraform
        uses: hashicorp/setup-terraform@v3

      - name: Azure Login
        uses: azure/login@v2
        with:
          client-id: ${{ vars.ARM_CLIENT_ID }}
          tenant-id: ${{ vars.ARM_TENANT_ID }}
          subscription-id: ${{ vars.ARM_SUBSCRIPTION_ID }}

      - name: Terraform Init
        run: terraform init -input=false

      - name: Terraform Apply
        run: terraform apply -input=false -auto-approve
```

Configure required reviewers in the GitHub repository's `production` Environment settings.

**Important:** This simplified example generates a new plan during the validation job but applies the current configuration again in the deployment job. For stronger production controls, save and securely transfer the reviewed plan artifact, verify its integrity, and apply that exact plan after approval.

Do not expose sensitive plan files as public artifacts.

## 11. GitHub Actions Triggers

GitHub Actions supports different workflow triggers.

### Pull Request

```yaml
on:
  pull_request:
    branches:
      - main
```

Runs when a pull request targets the main branch.

### Push

```yaml
on:
  push:
    branches:
      - main
```

Runs when changes are pushed to the main branch.

### Manual Trigger

```yaml
on:
  workflow_dispatch:
```

Allows a user to start the workflow manually from GitHub.

For infrastructure deployment, restrict who can trigger Production workflows.

## 12. Terraform Pipeline Best Practices

- Use Workload Identity Federation.
- Avoid hardcoded secrets.
- Protect Production branches.
- Require approval before Production deployment.
- Use remote Terraform State.
- Commit `.terraform.lock.hcl`.
- Run Terraform Format and Validate.
- Include security scanning.
- Review Terraform Plan before applying.
- Restrict GitHub Actions permissions.
- Pin third-party actions to reviewed versions or commit SHAs.
- Keep plan artifacts private and short-lived.
- Separate Dev and Production environments.
- Use least-privilege Azure RBAC permissions.

## 13. Common Pipeline Errors

### Error 1: Terraform Command Not Found

Cause: Terraform CLI is not installed in the runner.

Solution: Add the Terraform setup action.

### Error 2: Azure Authentication Failed

Possible causes:

- Incorrect Client ID.
- Incorrect Tenant ID.
- Incorrect Subscription ID.
- Federated identity configuration mismatch.
- Missing Azure permissions.

Verify the Azure identity and GitHub federation configuration.

### Error 3: Terraform Init Failed

Possible causes:

- Incorrect backend configuration.
- Missing Storage Account.
- Missing Blob Container.
- Missing Blob data permissions.

Verify the remote backend and its authentication settings.

### Error 4: Terraform Plan Failed

Possible causes:

- Invalid Terraform configuration.
- Missing required variables.
- Azure resource configuration errors.
- Insufficient permissions.

Review the workflow logs and Terraform error message.

### Error 5: Production Deployment Blocked

Possible causes:

- Required reviewer has not approved.
- GitHub Environment protection rules are not satisfied.
- Deployment permissions are restricted.

Check the GitHub Environment configuration.

## 14. Real-World DevOps Use Case

Suppose a company manages Azure infrastructure using Terraform.

A developer updates Terraform configuration and creates a pull request.

The GitHub Actions pipeline automatically:

1. Checks out the code.
2. Installs Terraform.
3. Authenticates with Azure.
4. Initializes Terraform.
5. Checks formatting.
6. Validates configuration.
7. Scans for security issues.
8. Generates a Terraform Plan.
9. Waits for Production approval.
10. Applies the reviewed infrastructure changes.

This creates a controlled and repeatable infrastructure deployment process.

## 15. Interview Questions and Answers

**Q1. What is Terraform CI/CD?**

It is the automation of Terraform validation, planning, and infrastructure deployment using CI/CD tools.

**Q2. What is GitHub Actions?**

GitHub Actions is a workflow automation platform integrated into GitHub.

**Q3. Where are GitHub Actions workflow files stored?**

Inside the `.github/workflows/` directory.

**Q4. What does `terraform init` do?**

It initializes the Terraform working directory, downloads providers, and configures the backend.

**Q5. What does `terraform validate` do?**

It checks Terraform configuration syntax and internal consistency.

**Q6. What is the purpose of `terraform plan`?**

It previews the infrastructure changes Terraform intends to make.

**Q7. Why is Production approval important?**

It ensures infrastructure changes are reviewed before they affect production systems.

**Q8. What is Workload Identity Federation?**

It allows GitHub Actions to authenticate with Azure without storing long-lived client secrets.

**Q9. Why should Terraform State be stored remotely?**

Remote State supports shared access, centralized storage, and state locking when supported by the backend.

**Q10. What is the purpose of `terraform apply`?**

It applies the planned infrastructure changes.

## 16. Key Takeaways

- GitHub Actions can automate Terraform workflows.
- Workflow files use YAML.
- Terraform Init, Format, Validate, and Plan are important CI steps.
- Terraform Apply deploys infrastructure.
- Workload Identity Federation provides secure Azure authentication.
- Remote State supports team collaboration.
- Security scanning helps identify infrastructure risks.
- Production deployments should have appropriate approval controls.

**Conclusion:** Terraform CI/CD with GitHub Actions helps DevOps Engineers automate Azure infrastructure deployment using secure, repeatable, and controlled workflows.
