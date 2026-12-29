# Azure Key Vault and Secrets Management

## 1. What Is Azure Key Vault?

Azure Key Vault is a cloud service used to securely store and manage sensitive information.

It helps protect secrets, cryptographic keys, and certificates.

Examples:

- Database passwords
- API keys
- Application secrets
- Connection strings
- TLS/SSL certificates
- Encryption keys

## 2. Why Is Azure Key Vault Important?

Applications often require sensitive information to connect to databases and external services.

Storing these values directly in source code is unsafe.

Azure Key Vault helps teams:

- Store secrets securely.
- Control access to sensitive information.
- Manage certificates.
- Protect cryptographic keys.
- Monitor access activities.
- Reduce exposure of credentials.
- Integrate secrets with supported Azure services.

## 3. Types of Objects in Azure Key Vault

Azure Key Vault supports three main types of objects.

### 3.1 Secrets

Secrets are used to store sensitive values.

Examples:

- Database passwords
- API tokens
- Connection strings

### 3.2 Keys

Keys are used for cryptographic operations.

Examples:

- Encryption
- Decryption
- Digital signatures

### 3.3 Certificates

Certificates help establish identity and secure communication.

Examples:

- TLS certificates
- SSL certificates
- Application authentication certificates

## 4. Azure Key Vault Architecture

```text
        Application
             |
             v
       Azure Identity
             |
             v
        Azure Key Vault
             |
      +------+------+
      |      |      |
    Secrets  Keys  Certificates
      |      |      |
      +------+------+
             |
             v
      Secure Application
```

An application authenticates using an approved identity and retrieves only the secrets it is authorized to access.

## 5. What Is a Secret?

A secret is a sensitive value stored securely in Key Vault.

Example:

```text
Secret Name: DatabasePassword
Secret Value: ***************
```

The application can retrieve the secret when it needs to connect to a database.

Never store real passwords or tokens in public GitHub repositories.

## 6. What Is Managed Identity?

Managed Identity is an identity provided by Microsoft Entra ID for supported Azure resources.

It allows an application to authenticate to supported Azure services without storing credentials in application code.

Types:

### System-Assigned Managed Identity

- Created for a particular Azure resource.
- Its lifecycle is tied to that resource.
- Deleted when the associated resource is deleted.

### User-Assigned Managed Identity

- Created as a separate Azure resource.
- Can be assigned to multiple supported resources.
- Has an independent lifecycle.

## 7. What Is RBAC?

RBAC stands for Role-Based Access Control.

Azure Key Vault can use Azure RBAC to control access to vault data.

Example:

A web application may receive the Key Vault Secrets User role to read secrets.

Important:

Azure resource management permissions and access to Key Vault data are separate permission concepts.

Assign only the permissions required by the application.

## 8. Azure CLI: Create a Key Vault

Example:

```bash
az keyvault create \
  --name YOUR_UNIQUE_VAULT_NAME \
  --resource-group DevOps-Practice-RG \
  --location centralindia \
  --enable-rbac-authorization true
```

Replace `YOUR_UNIQUE_VAULT_NAME` with a globally unique vault name that meets Azure naming requirements.

## 9. Azure CLI: Store a Secret

Example:

```bash
az keyvault secret set \
  --vault-name YOUR_UNIQUE_VAULT_NAME \
  --name DatabasePassword \
  --value "REPLACE_WITH_A_SECRET"
```

Use a test value in a learning environment. Avoid putting real credentials in shell history or shared scripts.

## 10. Azure CLI: Retrieve a Secret

Example:

```bash
az keyvault secret show \
  --vault-name YOUR_UNIQUE_VAULT_NAME \
  --name DatabasePassword \
  --query value \
  --output tsv
```

This command displays the secret value in the terminal.

Be careful not to expose the output in logs, screenshots, or shared terminals.

## 11. Integrating Key Vault with .NET

ASP.NET Core applications can retrieve configuration from Azure Key Vault using supported Azure SDK libraries.

A common package is:

```bash
dotnet add package Azure.Extensions.AspNetCore.Configuration.Secrets
```

A simplified `Program.cs` example:

```csharp
using Azure.Identity;

var builder = WebApplication.CreateBuilder(args);

var keyVaultUri = builder.Configuration["KeyVaultUri"];

if (!string.IsNullOrWhiteSpace(keyVaultUri))
{
    builder.Configuration.AddAzureKeyVault(
        new Uri(keyVaultUri),
        new DefaultAzureCredential());
}

builder.Services.AddControllersWithViews();

var app = builder.Build();

app.MapDefaultControllerRoute();

app.Run();
```

The application needs an appropriate Azure identity and permission to read the required secrets.

The `KeyVaultUri` setting should point to the actual vault URI.

## 12. Key Vault Best Practices

- Never hardcode passwords in source code.
- Use Managed Identity where supported.
- Apply least-privilege access.
- Enable appropriate logging and monitoring.
- Configure soft delete and purge protection.
- Use private networking where required.
- Rotate secrets according to policy.
- Restrict access to production secrets.
- Avoid printing secret values in logs.
- Review access permissions regularly.

## 13. Real-World DevOps Scenario

Suppose an ASP.NET Core application runs on Azure App Service and connects to Azure SQL Database.

A secure approach:

1. Create an Azure Key Vault.
2. Store the database connection information as a secret.
3. Enable the App Service Managed Identity.
4. Assign the required Key Vault data access role.
5. Configure the application to retrieve the secret.
6. Test database connectivity.
7. Monitor access and failures.

This avoids keeping database credentials directly in application source code.

## 14. Common Interview Questions

**Q1. What is Azure Key Vault?**

Azure Key Vault is a service used to securely store and manage secrets, keys, and certificates.

**Q2. What is a secret?**

A secret is sensitive information such as a password, API key, or connection string.

**Q3. What is Managed Identity?**

Managed Identity provides an Azure resource with an identity that can authenticate to supported services without storing application credentials.

**Q4. What is the difference between system-assigned and user-assigned identity?**

A system-assigned identity is tied to one Azure resource, while a user-assigned identity is an independent resource that can be assigned to multiple supported resources.

**Q5. What is RBAC?**

Role-Based Access Control assigns permissions based on roles.

**Q6. Why should passwords not be stored in GitHub?**

Public or improperly secured repositories can expose credentials and allow unauthorized access.

**Q7. How can an Azure App Service access Key Vault?**

It can use Managed Identity with appropriate permissions to retrieve authorized secrets.

**Q8. What is secret rotation?**

Secret rotation is the process of periodically replacing credentials to reduce the risk of long-term exposure.

## 15. Practical Lab (Future Practice)

In a future Azure lab, we will:

1. Create an Azure Key Vault.
2. Store a test secret.
3. Enable Managed Identity on an Azure resource.
4. Assign the required Key Vault RBAC role.
5. Retrieve a secret securely.
6. Integrate Key Vault with an ASP.NET Core application.
7. Test application connectivity.
8. Review access logs.

Note: Azure Key Vault and related resources may incur charges. Review pricing before creating resources.

## Conclusion

Azure Key Vault provides secure management of secrets, keys, and certificates.

Managed Identity reduces the need to store credentials in application code.

RBAC helps control access to sensitive information.

These are essential security practices for Azure DevOps Engineers.
