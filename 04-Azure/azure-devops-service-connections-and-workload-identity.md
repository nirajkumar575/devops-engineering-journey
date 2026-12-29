# Azure DevOps Service Connections and Workload Identity Federation

## 1. Introduction

Azure DevOps pipelines often need access to external services such as:

- Azure Resource Manager
- Azure Container Registry (ACR)
- Azure Kubernetes Service (AKS)
- Azure SQL Database
- Azure Key Vault

A Service Connection allows Azure DevOps to authenticate and communicate with these external services.

Workload Identity Federation (WIF) provides passwordless authentication using trusted identity tokens.

These concepts are important for secure production CI/CD pipelines.

---

## 2. What Is a Service Connection?

A Service Connection is a configuration in Azure DevOps that allows pipelines to connect to external services.

For example, a pipeline may need to:

1. Build a .NET application.
2. Create a Docker image.
3. Push the image to Azure Container Registry.
4. Deploy the application to Azure.

The pipeline uses a service connection to authenticate with Azure.

### Architecture

```text
Developer
    |
    v
Azure Repos / GitHub
    |
    v
Azure DevOps Pipeline
    |
    v
Service Connection
    |
    v
Microsoft Entra ID
    |
    v
Azure Resources
```

---

## 3. Types of Azure DevOps Service Connections

Common service connection types include:

| Type | Purpose |
|---|---|
| Azure Resource Manager | Connects pipelines to Azure resources |
| Docker Registry | Connects to container registries |
| Kubernetes | Connects to Kubernetes clusters |
| GitHub | Connects to GitHub repositories |
| Generic | Connects to supported external services |

The required connection type depends on the deployment architecture.

---

## 4. What Is Workload Identity Federation?

Workload Identity Federation allows an application or CI/CD pipeline to authenticate without storing a long-lived client secret.

Azure DevOps obtains a signed identity token and Microsoft Entra ID validates that token based on a configured trust relationship.

### Traditional Authentication

```text
Azure DevOps Pipeline
        |
        v
Client ID + Client Secret
        |
        v
Microsoft Entra ID
        |
        v
Azure Resources
```

### Workload Identity Federation

```text
Azure DevOps Pipeline
        |
        v
Federated Identity Token
        |
        v
Microsoft Entra ID
        |
        v
Token Validation
        |
        v
Azure Resources
```

WIF reduces the need to manage long-lived credentials.

It does not remove the need for appropriate permissions or secure pipeline configuration.

---

## 5. Service Connection Authentication Methods

Azure Resource Manager service connections can use different authentication approaches.

| Authentication | Description |
|---|---|
| Workload Identity Federation | Uses federated identity tokens |
| Service Principal with Secret | Uses an application identity and client secret |
| Managed Identity | Uses a supported managed identity configuration |

For new supported configurations, workload identity federation is generally preferred over long-lived client secrets.

---

## 6. Creating an Azure Resource Manager Service Connection

In Azure DevOps:

1. Open your Azure DevOps organization.
2. Select your project.
3. Open Project Settings.
4. Select Service Connections.
5. Choose New Service Connection.
6. Select Azure Resource Manager.
7. Select Workload Identity Federation if available.
8. Choose the appropriate subscription and scope.
9. Configure the connection name.
10. Save the service connection.

Example service connection name:

```text
Azure-DevOps-Service-Connection
```

Use a meaningful name so that pipeline configurations are easy to understand.

### Important Security Setting

Avoid granting access to all pipelines unless there is a genuine requirement.

Authorize only the pipelines that need the service connection.

---

## 7. Azure RBAC Permissions

A service connection needs sufficient Azure permissions to perform its tasks.

Common Azure roles include:

| Role | Purpose |
|---|---|
| Reader | View Azure resources |
| Contributor | Manage resources without granting role assignment permissions |
| Owner | Full resource management, including access management |
| AcrPush | Push container images to Azure Container Registry |
| AcrPull | Pull container images from Azure Container Registry |

### Example

If a pipeline only needs to deploy an application to an existing resource group, assign the minimum required permissions at the appropriate scope.

Do not assign Owner unnecessarily.

For ACR, use the appropriate registry permissions and authentication model supported by the registry configuration.

---

## 8. Using a Service Connection in YAML

Example Azure DevOps pipeline:

```yaml
trigger:
  - main

pool:
  vmImage: ubuntu-latest

steps:
  - task: AzureCLI@2
    displayName: "Verify Azure Connection"
    inputs:
      azureSubscription: "Azure-DevOps-Service-Connection"
      scriptType: bash
      scriptLocation: inlineScript
      inlineScript: |
        az account show --output table
```

The `azureSubscription` input references the configured Azure Resource Manager service connection.

The pipeline task uses that connection to authenticate with Azure.

---

## 9. Deploying an Azure Resource

Example pipeline step:

```yaml
- task: AzureCLI@2
  displayName: "List Resource Groups"
  inputs:
    azureSubscription: "Azure-DevOps-Service-Connection"
    scriptType: bash
    scriptLocation: inlineScript
    inlineScript: |
      az group list --output table
```

This step lists the resource groups visible to the identity used by the service connection.

The identity must have the required permissions.

---

## 10. Service Connection Security Best Practices

1. Prefer Workload Identity Federation where supported.
2. Avoid storing long-lived client secrets.
3. Apply least-privilege RBAC permissions.
4. Restrict service connections to authorized pipelines.
5. Use separate connections for different environments when appropriate.
6. Review service connection permissions regularly.
7. Protect production deployment pipelines.
8. Require approval for sensitive production environments.
9. Never print access tokens or credentials in pipeline logs.
10. Audit changes to service connections.

---

## 11. Development and Production Separation

Production and development deployments should have appropriate access boundaries.

Example:

```text
Azure DevOps Project
        |
        +---------------------+
        |                     |
        v                     v
   Development            Production
        |                     |
        v                     v
 Dev Service Connection  Prod Service Connection
        |                     |
        v                     v
  Dev Resource Group     Prod Resource Group
```

Use separate permissions and approvals to reduce the risk of accidental production changes.

---

## 12. Common Problems and Solutions

| Problem | Possible Cause | Solution |
|---|---|---|
| Authentication failed | Federated identity trust is incorrect | Verify issuer, subject, and audience |
| Authorization failed | Missing Azure RBAC permissions | Review role assignments |
| Pipeline cannot access connection | Connection not authorized | Authorize the pipeline |
| Resource not found | Wrong subscription or scope | Check the selected subscription |
| Deployment denied | Insufficient permissions | Assign the minimum required role |
| Token validation failed | Federation configuration mismatch | Verify identity configuration |

### Important

A successful authentication does not guarantee authorization.

Authentication verifies identity. Authorization determines what that identity is allowed to do.

---

## 13. DevOps Interview Questions

**Q1. What is an Azure DevOps Service Connection?**

It is a configuration that allows Azure DevOps pipelines to authenticate with external services such as Azure.

**Q2. What is Workload Identity Federation?**

It is an authentication mechanism that allows a trusted workload to obtain access tokens without storing a long-lived client secret.

**Q3. What is Microsoft Entra ID?**

Microsoft Entra ID is Microsoft's identity and access management service.

**Q4. What is the difference between authentication and authorization?**

Authentication verifies who you are. Authorization determines what you can access.

**Q5. Why is WIF preferred over client secrets?**

WIF reduces the need to store and rotate long-lived client secrets.

**Q6. What is Azure RBAC?**

Azure Role-Based Access Control manages permissions to Azure resources.

**Q7. What is the Contributor role?**

It allows users or identities to manage Azure resources but does not generally allow them to grant other users access.

**Q8. Why should service connections not be available to every pipeline?**

Restricting access reduces the risk of unauthorized deployments and misuse of Azure permissions.

**Q9. Can one pipeline use multiple service connections?**

Yes. A pipeline can use multiple service connections when different tasks require access to different services or environments.

**Q10. What should you check when a pipeline receives an authorization error?**

Check the service connection, selected subscription, identity, RBAC role assignments, and resource scope.

---

## 14. Future Practical Lab

In a future practical lab, we will:

1. Open an Azure DevOps project.
2. Create an Azure Resource Manager service connection.
3. Configure Workload Identity Federation.
4. Review the Microsoft Entra identity configuration.
5. Assign the required Azure RBAC role.
6. Create a YAML pipeline.
7. Run an Azure CLI task.
8. Verify the Azure connection.
9. Restrict access to the required pipeline.
10. Configure production approval controls.

**Cost Warning:** Creating a service connection does not normally incur a separate Azure compute charge. However, Azure resources deployed or used by the pipeline may incur charges.

---

## 15. Summary

Azure DevOps Service Connections and Workload Identity Federation are important for secure CI/CD automation.

A DevOps Engineer should understand:

- Service Connections.
- Azure Resource Manager authentication.
- Workload Identity Federation.
- Microsoft Entra ID.
- Azure RBAC.
- Pipeline authorization.
- Production access controls.
- Secure YAML pipelines.

These skills are valuable for Azure DevOps Engineer and Cloud DevOps Engineer roles.
