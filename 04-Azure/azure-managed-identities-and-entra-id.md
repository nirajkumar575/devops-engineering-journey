# Azure Managed Identities and Microsoft Entra ID

## 1. What is Microsoft Entra ID?

Microsoft Entra ID (formerly Azure Active Directory or Azure AD) is Microsoft's cloud-based identity and access management service.

It helps organizations manage:

- Users
- Groups
- Applications
- Service principals
- Authentication
- Access permissions

Example:

A developer signs in to Azure Portal using their organizational account. Microsoft Entra ID verifies their identity.

## 2. What is Authentication?

Authentication verifies who you are.

Example:

```text
Username + Password + MFA
             |
             v
     Identity Verification
             |
             v
       Authentication
```

## 3. What is Authorization?

Authorization determines what an authenticated identity is allowed to do.

Example:

A user may be allowed to:

- View a Storage Account.
- Read files from a storage container.
- Deploy an application.
- Create or delete resources, if granted the necessary permissions.

**Remember:**

- Authentication = Who are you?
- Authorization = What are you allowed to do?

## 4. What is Managed Identity?

Managed Identity is an identity automatically managed by Azure for an Azure resource.

It allows supported Azure services to authenticate to other services without storing passwords, client secrets, or access keys in application code.

Example:

An Azure App Service needs to read a secret from Azure Key Vault.

Without Managed Identity:

```text
Application
    |
    v
Stored Client Secret
    |
    v
Azure Key Vault
```

With Managed Identity:

```text
Azure App Service
        |
        v
Managed Identity
        |
        v
Microsoft Entra ID
        |
        v
Azure Key Vault
```

The application obtains an access token through the Azure identity platform.

## 5. Types of Managed Identity

There are two types.

### A. System-Assigned Managed Identity

A system-assigned identity is created as part of an Azure resource.

Characteristics:

- Has a one-to-one relationship with its Azure resource.
- Its lifecycle is connected to that resource.
- Deleting the resource also deletes its system-assigned identity.
- Useful when an identity belongs to only one resource.

Example:

```text
Azure App Service
       |
       v
System-Assigned Identity
       |
       v
Azure Key Vault
```

### B. User-Assigned Managed Identity

A user-assigned identity is created as a separate Azure resource.

Characteristics:

- Independent lifecycle.
- Can be assigned to multiple supported Azure resources.
- Can be reused across applications.
- Must be managed separately.

Example:

```text
User-Assigned Identity
        |
        +------ App Service
        |
        +------ Virtual Machine
        |
        +------ Container App
```

## 6. System-Assigned vs User-Assigned

| Feature | System-Assigned | User-Assigned |
|---|---|---|
| Creation | Along with Azure resource | Separate resource |
| Lifecycle | Tied to resource | Independent |
| Sharing | Not shared as one identity | Can be shared |
| Management | Resource-level | Separate identity resource |
| Common use | Single application resource | Multiple resources |

## 7. What is a Service Principal?

A Service Principal is an identity used by an application or automation process to access resources.

For example, a CI/CD pipeline may use an application identity to deploy resources to Azure.

A service principal can authenticate using configured credentials or a federated identity credential.

Managed identities are a special Azure-managed way for Azure resources to obtain application identities without managing their own secrets.

## 8. Managed Identity vs Service Principal

| Feature | Managed Identity | Service Principal |
|---|---|---|
| Main use | Azure resource authentication | Application and automation authentication |
| Credential management | Managed by Azure | Depends on authentication method |
| Secret storage | No application-managed secret required | May use a certificate or client secret |
| Common example | App Service accessing Key Vault | External CI/CD system accessing Azure |

## 9. What is Azure RBAC?

Azure Role-Based Access Control (Azure RBAC) manages what an identity can do on Azure resources.

Examples of built-in roles:

| Role | Permission |
|---|---|
| Reader | View resources |
| Contributor | Manage resources, but cannot grant access |
| Owner | Manage resources and grant access |
| Storage Blob Data Reader | Read blob data |
| Key Vault Secrets User | Read secret contents, subject to the applicable Key Vault permission model |

**Important:** Azure RBAC roles and Microsoft Entra directory roles are different permission systems.

## 10. Azure CLI Commands

### Login to Azure

```bash
az login
```

### Show Current Account

```bash
az account show --output table
```

### List Managed Identities in a Resource Group

```bash
az identity list \
  --resource-group DevOps-Practice-RG \
  --output table
```

### Show a User-Assigned Identity

```bash
az identity show \
  --name my-managed-identity \
  --resource-group DevOps-Practice-RG
```

### List App Services

```bash
az webapp list \
  --resource-group DevOps-Practice-RG \
  --output table
```

### Enable System-Assigned Identity on an App Service

```bash
az webapp identity assign \
  --name my-app-service \
  --resource-group DevOps-Practice-RG
```

Replace the example App Service name with your actual resource name.

### Show App Service Identity

```bash
az webapp identity show \
  --name my-app-service \
  --resource-group DevOps-Practice-RG
```

### List Role Assignments

```bash
az role assignment list \
  --assignee <IDENTITY-PRINCIPAL-ID> \
  --all \
  --output table
```

Replace the placeholder with the identity's principal ID.

## 11. Managed Identity with Azure Key Vault

A common DevOps scenario is allowing an Azure application to read secrets from Key Vault.

Architecture:

```text
Azure App Service
       |
       v
Managed Identity
       |
       v
Microsoft Entra ID
       |
       v
Access Token
       |
       v
Azure Key Vault
       |
       v
Application Secret
```

Steps:

1. Enable Managed Identity on the application.
2. Identify its principal ID.
3. Grant the identity the required Key Vault permissions.
4. Configure the application to request a token.
5. Read the required secret.

Follow the Key Vault permission model configured for the vault. Prefer the least-privilege role needed for the operation.

## 12. Managed Identity in CI/CD

Managed Identity is useful when an application running on an Azure resource needs to access other Azure services.

For GitHub Actions or another external CI/CD runner, use Microsoft Entra Workload Identity Federation (OIDC) where supported.

Example:

```text
GitHub Actions
      |
      v
OIDC Token
      |
      v
Microsoft Entra ID
      |
      v
Azure Access Token
      |
      v
Azure Resources
```

This avoids storing a long-lived client secret in GitHub repository secrets.

## 13. Security Best Practices

- Prefer Managed Identity for supported Azure-hosted workloads.
- Prefer OIDC federation for supported external CI/CD systems.
- Avoid hardcoding passwords and secrets in source code.
- Follow the principle of least privilege.
- Assign only the permissions required by the application.
- Review role assignments regularly.
- Rotate credentials when credentials are necessary.
- Monitor identity activity and authentication failures.

## 14. Common Troubleshooting

| Problem | Possible Reason |
|---|---|
| Access denied | Required RBAC role is missing |
| Token request fails | Identity is not enabled or configured |
| Key Vault secret cannot be read | Missing secret-reading permission |
| Wrong identity used | Application is selecting a different identity |
| CI/CD login fails | OIDC federation configuration is incorrect |
| Role assignment not working immediately | Permission propagation may take time |

## 15. DevOps Real-World Use Cases

A DevOps Engineer uses Managed Identity and Entra ID for:

1. Secure App Service access to Key Vault.
2. Allowing Azure VMs to access Storage Accounts.
3. Automating Azure resource management.
4. Secure application-to-application authentication.
5. Connecting GitHub Actions to Azure using OIDC.
6. Managing access permissions with Azure RBAC.

## 16. Interview Questions and Answers

**Q1. What is Microsoft Entra ID?**

It is Microsoft's cloud-based identity and access management service.

**Q2. What is Authentication?**

Authentication verifies the identity of a user or application.

**Q3. What is Authorization?**

Authorization determines what an authenticated identity is allowed to access or perform.

**Q4. What is Managed Identity?**

It is an Azure-managed identity that allows supported Azure resources to authenticate to other services without managing application credentials.

**Q5. What are the two types of Managed Identity?**

System-assigned and user-assigned.

**Q6. What is the difference between System-Assigned and User-Assigned Identity?**

System-assigned identity is tied to one Azure resource. User-assigned identity is a separate resource that can be reused.

**Q7. What is a Service Principal?**

It is an application identity used to authenticate and access resources.

**Q8. What is Azure RBAC?**

Azure RBAC controls access to Azure resources through role assignments.

**Q9. Why is Managed Identity more secure than hardcoded credentials?**

It avoids storing application-managed passwords or secrets in code and lets Azure manage identity credentials.

**Q10. What is OIDC in GitHub Actions?**

OIDC allows GitHub Actions to obtain an Azure access token through Microsoft Entra ID without storing a long-lived client secret.

## 17. Future Practical Lab

In a future lab, we will:

1. Enable Managed Identity on an Azure App Service.
2. Find its principal ID.
3. Create or inspect an Azure Key Vault.
4. Assign the required Key Vault permissions.
5. Configure the application to access a secret.
6. Verify secure access without hardcoded credentials.

**Cost Warning:** Managed Identity itself generally does not have a separate charge, but Azure resources such as App Service and Key Vault may incur charges depending on their configuration and usage.

## Conclusion

Managed Identity and Microsoft Entra ID are essential for secure cloud authentication.

A DevOps Engineer should understand identity types, Service Principals, Azure RBAC, Key Vault access, and OIDC-based CI/CD authentication.
