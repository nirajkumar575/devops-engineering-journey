# CI/CD Security and Secrets Management

## 1. What Is CI/CD Security?

CI/CD security is the practice of protecting software delivery pipelines, source code, credentials, build environments, and deployment processes from security threats.

It helps prevent unauthorized access, credential leaks, and insecure deployments.

## 2. What Are Secrets?

Secrets are sensitive values used by applications and pipelines.

Examples:

- Database passwords.
- API keys.
- Access tokens.
- SSH private keys.
- Cloud credentials.
- Connection strings.
- Registry credentials.

Secrets must never be committed directly to Git repositories.

## 3. Why Is Secrets Management Important?

Exposing secrets can lead to:

- Unauthorized access.
- Database compromise.
- Cloud resource misuse.
- Data theft.
- Production application compromise.
- Unexpected cloud charges.

Secure secrets management protects applications and infrastructure.

## 4. GitHub Actions Secrets

GitHub Actions provides encrypted secrets that can be accessed inside workflows.

### Adding Repository Secrets

1. Open your GitHub repository.
2. Navigate to Settings.
3. Open Secrets and variables.
4. Select Actions.
5. Click New repository secret.
6. Enter the secret name and value.
7. Save the secret.

### Using Secrets in a Workflow

Example:

```yaml
name: Secure CI Pipeline

on:
  push:
    branches:
      - main

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout Code
        uses: actions/checkout@v4

      - name: Use Secret
        env:
          API_TOKEN: ${{ secrets.API_TOKEN }}
        run: |
          if [ -n "$API_TOKEN" ]; then
            echo "API token is configured"
          else
            echo "API token is missing"
            exit 1
          fi
```

**Important:** Never print the actual secret in workflow logs.

## 5. Azure DevOps Secure Variables

Azure DevOps supports secret variables to store sensitive pipeline values.

### Creating a Secret Variable

1. Open your Azure DevOps project.
2. Navigate to Pipelines.
3. Open Library or pipeline variables.
4. Create a variable.
5. Enable the Keep this value secret option.
6. Save the variable.

### Using a Secret Variable

Example:

```yaml
steps:
  - script: |
      if [ -n "$API_TOKEN" ]; then
        echo "Secret variable is configured"
      else
        echo "Secret variable is missing"
        exit 1
      fi
    env:
      API_TOKEN: $(API_TOKEN)
```

Secret variables should be mapped to environment variables when needed.

## 6. Azure Key Vault Integration

Azure Key Vault is a service used to securely store and manage:

- Secrets.
- Encryption keys.
- Certificates.

It can be integrated with Azure DevOps pipelines to retrieve secrets securely.

Typical workflow:

1. Store secrets in Azure Key Vault.
2. Configure an Azure Resource Manager service connection.
3. Grant the required Key Vault permissions.
4. Configure a pipeline task to retrieve secrets.
5. Use the retrieved values securely.

Example task:

```yaml
steps:
  - task: AzureKeyVault@2
    inputs:
      azureSubscription: '<service-connection-name>'
      KeyVaultName: '<key-vault-name>'
      SecretsFilter: 'DatabasePassword'
      RunAsPreJob: false
```

The pipeline identity must have permission to retrieve the selected secret.

## 7. Service Connections

A service connection allows Azure DevOps to authenticate with external services such as:

- Azure subscriptions.
- Container registries.
- Kubernetes clusters.
- Other cloud services.

### Best Practices

- Use workload identity federation where supported.
- Prefer short-lived credentials.
- Apply least-privilege permissions.
- Restrict access to service connections.
- Avoid unnecessary administrator permissions.
- Review and rotate credentials when required.

## 8. CI/CD Security Best Practices

### 1. Never Hardcode Secrets

Do not write passwords or tokens directly in source code or YAML files.

### 2. Use Secure Secret Storage

Use GitHub Secrets, Azure DevOps secret variables, or Azure Key Vault.

### 3. Apply Least Privilege

Give pipelines only the permissions they need.

### 4. Protect Branches

Use branch protection rules and pull request reviews.

### 5. Scan Dependencies

Identify vulnerable third-party packages.

### 6. Scan Container Images

Use container image scanning tools to identify vulnerabilities.

### 7. Review Third-Party Actions

Use trusted GitHub Actions and pin dependencies appropriately.

### 8. Secure Build Agents

Keep build agents updated and restrict access to self-hosted agents.

### 9. Monitor Pipeline Activity

Review pipeline execution history, permissions, and security alerts.

## 9. Common CI/CD Security Mistakes

| Mistake | Risk |
|---|---|
| Hardcoded passwords | Credential exposure |
| Printing secrets in logs | Secret leakage |
| Excessive permissions | Unauthorized access |
| Untrusted pipeline dependencies | Supply chain attacks |
| Unprotected branches | Unauthorized code changes |
| Outdated dependencies | Known vulnerabilities |
| Shared credentials | Difficult access control |

## 10. Interview Questions

**Q1. What is CI/CD security?**

It is the practice of protecting pipelines, credentials, code, and deployment environments.

**Q2. What are pipeline secrets?**

Sensitive values such as passwords, tokens, and API keys used during pipeline execution.

**Q3. What are GitHub Actions Secrets?**

Encrypted repository, environment, or organization-level values used securely in workflows.

**Q4. What is Azure Key Vault?**

A cloud service for securely storing and managing secrets, keys, and certificates.

**Q5. What is the principle of least privilege?**

Giving a user or pipeline only the minimum permissions required to perform its tasks.

**Q6. Why should we avoid hardcoding secrets?**

Hardcoded secrets can be exposed through source control, logs, or build artifacts.

**Q7. What is a service connection?**

A configured connection that allows Azure DevOps to authenticate with an external service.

## 11. Practical Lab Roadmap

Later, practice these tasks:

1. Create a GitHub repository secret.
2. Access the secret from a GitHub Actions workflow.
3. Create an Azure DevOps secret variable.
4. Use the secret variable in a pipeline.
5. Create an Azure Key Vault.
6. Configure secure pipeline access to Key Vault.
7. Configure a service connection.
8. Review pipeline permissions and logs.

**Cost note:** Azure Key Vault and related cloud resources may incur charges. Check current pricing before creating resources and remove unused resources after practice.

---

## Summary

CI/CD security protects the complete software delivery process.

A DevOps Engineer should understand secrets management, secure variables, Azure Key Vault, service connections, least privilege, and pipeline security.
