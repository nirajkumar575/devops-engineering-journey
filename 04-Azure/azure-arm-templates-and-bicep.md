# Azure ARM Templates and Bicep

## 1. Introduction

Infrastructure as Code (IaC) is a DevOps practice in which infrastructure is created and managed using code instead of manual configuration.

Azure provides two important technologies for infrastructure deployment:

- Azure Resource Manager (ARM) Templates
- Azure Bicep

These tools help automate Azure infrastructure provisioning.

## 2. What is Azure Resource Manager (ARM)?

Azure Resource Manager is the deployment and management service for Azure resources.

It provides a consistent management layer for creating, updating, and deleting Azure resources.

Examples of Azure resources:

- Virtual Machines
- Virtual Networks
- Storage Accounts
- App Services
- Azure SQL Databases
- Network Security Groups

## 3. What is an ARM Template?

An ARM Template is a JSON file that describes the Azure infrastructure you want to deploy.

Instead of manually creating resources through the Azure Portal, you define the required resources in a template.

### Example

```json
{
  "$schema": "https://schema.management.azure.com/schemas/2019-04-01/deploymentTemplate.json#",
  "contentVersion": "1.0.0.0",
  "resources": [
    {
      "type": "Microsoft.Storage/storageAccounts",
      "apiVersion": "2023-01-01",
      "name": "mystorageaccount123",
      "location": "centralindia",
      "sku": {
        "name": "Standard_LRS"
      },
      "kind": "StorageV2"
    }
  ]
}
```

This example describes an Azure Storage Account.

The storage account name must follow Azure naming rules and be globally unique.

## 4. What is Azure Bicep?

Azure Bicep is a declarative language used to deploy Azure resources.

It provides a simpler syntax than writing ARM Templates directly in JSON.

Bicep files use the `.bicep` extension.

### Example Bicep Template

```bicep
param location string = 'centralindia'

param storageAccountName string

resource storageAccount 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: storageAccountName
  location: location
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
}
```

This template defines an Azure Storage Account.

## 5. ARM Templates vs Bicep

| Feature | ARM Templates | Bicep |
|---|---|---|
| Format | JSON | Bicep language |
| Readability | More verbose | Easier to read |
| Deployment | Azure Resource Manager | Azure Resource Manager |
| Reusability | Parameters and linked/nested templates | Modules and parameters |
| Compilation | JSON is deployed directly | Compiles to ARM JSON |
| Best Use | Existing JSON-based IaC | New Azure IaC development |

**Important:** Bicep does not replace Azure Resource Manager. Bicep compiles into ARM JSON templates, which Azure Resource Manager deploys.

## 6. Important Bicep Concepts

| Concept | Purpose |
|---|---|
| param | Defines input parameters |
| var | Defines reusable values |
| resource | Declares an Azure resource |
| module | Reuses another Bicep deployment |
| output | Returns deployment information |
| scope | Defines deployment scope |
| dependsOn | Defines explicit dependencies |

## 7. Bicep File Structure

```text
azure-infrastructure/
│
├── main.bicep
├── parameters.json
│
└── modules/
    ├── storage.bicep
    ├── network.bicep
    └── vm.bicep
```

This structure helps organize larger infrastructure projects.

## 8. Azure CLI Commands for Bicep

Check Azure CLI version:

```bash
az version
```

Check Bicep version:

```bash
az bicep version
```

Install or update Bicep:

```bash
az bicep install
```

Upgrade Bicep:

```bash
az bicep upgrade
```

Compile Bicep to ARM JSON:

```bash
az bicep build --file main.bicep
```

This creates a corresponding JSON template.

## 9. Validate a Bicep Deployment

Validate a template before deploying it:

```bash
az deployment group validate \
  --resource-group DevOps-Practice-RG \
  --template-file main.bicep
```

Validation checks the deployment template and its configuration.

## 10. Deploy Bicep Infrastructure

```bash
az deployment group create \
  --resource-group DevOps-Practice-RG \
  --template-file main.bicep
```

This deploys the resources described in the Bicep file to the specified resource group.

If required parameters are not provided in the file, pass them using appropriate parameter options.

## 11. What is What-If Deployment?

What-If helps preview the changes that an ARM or Bicep deployment would make before applying them.

Command:

```bash
az deployment group what-if \
  --resource-group DevOps-Practice-RG \
  --template-file main.bicep
```

It helps identify:

- Resources that will be created.
- Resources that will be modified.
- Resources that will be deleted.

**DevOps Tip:** Always review What-If output before deploying changes to production.

## 12. Infrastructure as Code Benefits

1. Repeatable infrastructure deployments.
2. Version control through Git.
3. Reduced manual configuration errors.
4. Consistent environments.
5. Easier infrastructure reviews.
6. Automated deployment through CI/CD.
7. Better documentation of infrastructure.

## 13. Bicep with GitHub Actions

Bicep can be integrated with GitHub Actions.

Example workflow:

```yaml
name: Azure Bicep Deployment

on:
  push:
    branches:
      - main

permissions:
  contents: read
  id-token: write

jobs:
  deploy:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout Repository
        uses: actions/checkout@v4

      - name: Login to Azure
        uses: azure/login@v2
        with:
          client-id: ${{ secrets.AZURE_CLIENT_ID }}
          tenant-id: ${{ secrets.AZURE_TENANT_ID }}
          subscription-id: ${{ secrets.AZURE_SUBSCRIPTION_ID }}

      - name: Deploy Bicep Template
        uses: azure/arm-deploy@v2
        with:
          resourceGroupName: DevOps-Practice-RG
          template: ./main.bicep
          failOnStdErr: false
```

This example assumes the Bicep file is in the repository root and Azure OIDC authentication is already configured.

For production, use protected environments, review deployment changes, and restrict permissions.

## 14. Best Practices

1. Store infrastructure code in Git.
2. Use meaningful resource names.
3. Use parameters for environment-specific values.
4. Separate reusable resources into modules.
5. Validate templates before deployment.
6. Use What-If before production deployment.
7. Follow least-privilege access.
8. Avoid hardcoding secrets.
9. Use separate development, testing, and production configurations.
10. Monitor infrastructure deployment results.

## 15. Common Troubleshooting

| Problem | Possible Cause |
|---|---|
| Template validation failed | Invalid resource configuration |
| Deployment failed | Missing permissions or unsupported configuration |
| Resource name conflict | Name is not unique |
| Invalid API version | Unsupported resource API version |
| Authorization failed | Insufficient Azure permissions |
| Parameter missing | Required parameter was not supplied |

## 16. Interview Questions and Answers

**Q1. What is Infrastructure as Code?**

IaC is the practice of creating and managing infrastructure using machine-readable configuration files.

**Q2. What is Azure Resource Manager?**

ARM is the Azure management and deployment service used to create, update, and delete Azure resources.

**Q3. What is an ARM Template?**

An ARM Template is a JSON file that declaratively defines Azure infrastructure.

**Q4. What is Azure Bicep?**

Bicep is a declarative language that simplifies authoring Azure infrastructure deployments.

**Q5. What is the difference between ARM and Bicep?**

ARM Templates use JSON, whereas Bicep provides a more readable language and compiles into ARM JSON.

**Q6. What is a Bicep module?**

A module is a reusable Bicep file that can be included in another Bicep deployment.

**Q7. What is What-If deployment?**

What-If previews the changes a deployment would make without applying those changes.

**Q8. Why is IaC important in DevOps?**

It enables repeatable, version-controlled, automated, and consistent infrastructure deployments.

## 17. Practical Lab (Future)

We will perform these tasks:

1. Create a Bicep project.
2. Define an Azure Storage Account.
3. Add deployment parameters.
4. Compile Bicep into ARM JSON.
5. Validate the template.
6. Preview changes using What-If.
7. Deploy resources using Azure CLI.
8. Verify the created resources.
9. Integrate Bicep with GitHub Actions.

**Cost Warning:** Infrastructure deployments may create billable resources. Review resource pricing and remove unused resources after completing the lab.

## 18. Summary

- ARM manages Azure resource deployments.
- ARM Templates define infrastructure using JSON.
- Bicep provides a simpler way to write Azure infrastructure code.
- Bicep compiles into ARM JSON.
- What-If helps preview infrastructure changes.
- GitHub Actions can automate Bicep deployments.

**DevOps Engineer Tip:** Learn Bicep alongside Terraform. Bicep is Azure-focused, while Terraform supports infrastructure management across multiple cloud providers.
