# Azure Governance, Policy and RBAC

## 1. What is Azure Governance?

Azure Governance is a collection of tools and practices used to manage Azure resources securely, consistently, and efficiently.

It helps organizations control:

- Resource creation
- User permissions
- Security policies
- Compliance
- Cost management
- Resource organization

## 2. Azure Management Hierarchy

Azure provides a hierarchy to organize and manage resources.

```text
Microsoft Entra Tenant
        |
        v
Management Groups
        |
        v
Subscriptions
        |
        v
Resource Groups
        |
        v
Resources
```

### Management Groups

Management Groups organize multiple Azure subscriptions.

Example:

```text
Company
   |
   +-- Production Management Group
   |       |
   |       +-- Production Subscription
   |
   +-- Development Management Group
           |
           +-- Development Subscription
```

### Subscriptions

A subscription is a logical container for Azure resources and billing.

### Resource Groups

A Resource Group is a logical container for resources that share a lifecycle or management purpose.

### Resources

Resources are individual Azure services, such as:

- Virtual Machines
- Storage Accounts
- Virtual Networks
- App Services
- SQL Databases

## 3. What is Azure RBAC?

RBAC stands for Role-Based Access Control.

Azure RBAC manages who can access Azure resources and what actions they can perform.

Example:

```text
DevOps Engineer
       |
       v
Azure RBAC
       |
       v
Contributor Role
       |
       v
Resource Group
       |
       v
Manage Resources
```

## 4. Important Azure RBAC Roles

| Role | Permissions |
|---|---|
| Owner | Full resource management and permission assignment |
| Contributor | Manage resources but cannot assign access |
| Reader | View resources only |
| User Access Administrator | Manage access to Azure resources |
| Storage Blob Data Reader | Read blob data |
| Storage Blob Data Contributor | Read, write, and delete blob data |

**Important:** Management-plane roles and data-plane roles are different. For example, Reader does not automatically grant access to read the contents of a Storage Account.

## 5. RBAC Scope

Azure RBAC assignments can be applied at different scopes.

```text
Management Group
       |
       v
Subscription
       |
       v
Resource Group
       |
       v
Individual Resource
```

Permissions assigned at a higher scope can be inherited by child scopes.

Example:

If a user receives Reader access at the Resource Group level, they can view resources within that Resource Group, subject to applicable permissions and restrictions.

## 6. What is Azure Policy?

Azure Policy helps organizations enforce rules and standards across Azure resources.

Examples:

- Allow resources only in approved regions.
- Require specific tags.
- Restrict certain VM sizes.
- Require secure configurations.
- Audit resources that do not follow company standards.

## 7. Azure Policy Effects

| Effect | Purpose |
|---|---|
| Deny | Blocks non-compliant resource operations |
| Audit | Records non-compliance |
| Append | Adds specified fields to a resource request |
| Modify | Adds or updates resource properties |
| DeployIfNotExists | Deploys related resources or configurations when conditions are met |
| AuditIfNotExists | Audits missing related resources or configurations |
| Disabled | Disables policy evaluation |

The exact behavior depends on the policy definition and assignment configuration.

## 8. Azure Policy vs RBAC

| Feature | Azure Policy | Azure RBAC |
|---|---|---|
| Main purpose | Enforce resource standards | Control access permissions |
| Controls | What configurations are allowed or compliant | Who can perform actions |
| Example | Restrict deployment to approved regions | Allow a user to create VMs |
| Focus | Governance and compliance | Authorization |

Remember:

- RBAC = Who can do what?
- Policy = Which resource configurations are allowed or compliant?

## 9. What are Azure Resource Locks?

Resource Locks protect important Azure resources from accidental deletion or modification.

Two common lock types:

| Lock | Behavior |
|---|---|
| CanNotDelete | Prevents deletion but allows modification |
| ReadOnly | Prevents modification and deletion through supported management operations |

Example:

A production database can have a CanNotDelete lock to reduce accidental deletion risk.

## 10. Azure CLI Commands

### List Subscriptions

```bash
az account list --output table
```

### Show Current Subscription

```bash
az account show --output table
```

### List Resource Groups

```bash
az group list --output table
```

### List Role Assignments

```bash
az role assignment list \
  --resource-group DevOps-Practice-RG \
  --output table
```

### List Role Definitions

```bash
az role definition list \
  --output table
```

### List Policy Assignments

```bash
az policy assignment list \
  --output table
```

### List Policy Definitions

```bash
az policy definition list \
  --output table
```

### List Resource Locks

```bash
az lock list \
  --resource-group DevOps-Practice-RG \
  --output table
```

### List Management Groups

```bash
az account management-group list \
  --output table
```

These are inspection commands. They do not change resource permissions or configurations.

## 11. Resource Tagging

Tags help organize resources and track ownership, environment, and cost allocation.

Example:

```text
Environment = Production
Project     = WebApplication
Owner       = DevOpsTeam
CostCenter  = IT
```

Add tags to a Resource Group:

```bash
az group update \
  --name DevOps-Practice-RG \
  --set tags.Environment=Learning tags.Owner=DevOps
```

View Resource Group tags:

```bash
az group show \
  --name DevOps-Practice-RG \
  --query tags \
  --output json
```

## 12. DevOps Real-World Governance Example

Imagine a company has three environments:

```text
Company
   |
   +-- Development
   |
   +-- Testing
   |
   +-- Production
```

Possible governance rules:

| Environment | Governance |
|---|---|
| Development | Developers can create and manage resources |
| Testing | Restricted resource sizes and approved regions |
| Production | Limited access, strict security policies, deletion protection |

A DevOps Engineer helps implement these rules using RBAC, Azure Policy, resource locks, and tags.

## 13. Security Best Practices

- Follow the principle of least privilege.
- Avoid assigning Owner access unnecessarily.
- Use groups for managing permissions where appropriate.
- Apply policies at suitable management scopes.
- Protect critical resources with appropriate locks.
- Use tags consistently.
- Review access assignments regularly.
- Monitor policy compliance.
- Separate production and development environments.

## 14. Common Troubleshooting

| Problem | Possible Reason |
|---|---|
| User cannot create resources | Missing RBAC permissions |
| Resource deployment is denied | Azure Policy Deny effect |
| User cannot delete a resource | CanNotDelete lock or insufficient permissions |
| Resource is non-compliant | Resource does not meet assigned policy |
| Access still fails after role assignment | Permission propagation, incorrect scope, or missing data-plane permission |

## 15. Interview Questions and Answers

**Q1. What is Azure Governance?**

Azure Governance is a set of tools and practices for managing Azure resources, security, compliance, and costs.

**Q2. What is Azure RBAC?**

RBAC controls who can access Azure resources and what actions they can perform.

**Q3. What is Azure Policy?**

Azure Policy enforces organizational rules and evaluates resource compliance.

**Q4. What is the difference between RBAC and Azure Policy?**

RBAC controls user permissions, while Azure Policy controls resource configurations and compliance.

**Q5. What is a Management Group?**

It is a container used to organize multiple Azure subscriptions.

**Q6. What is a Resource Group?**

It is a logical container for Azure resources.

**Q7. What is the Contributor role?**

It allows users to manage resources but does not allow them to assign access permissions.

**Q8. What is the Reader role?**

It allows users to view Azure resources without managing them.

**Q9. What is a Resource Lock?**

It protects Azure resources from accidental deletion or modification.

**Q10. What is the difference between CanNotDelete and ReadOnly?**

CanNotDelete prevents deletion, while ReadOnly prevents modification and deletion through supported management operations.

## 16. Future Practical Lab

In a future lab, we will:

1. Inspect Azure subscriptions.
2. Review Resource Groups and resource tags.
3. Inspect existing RBAC assignments.
4. Understand Azure Policy assignments.
5. Review resource lock configurations.
6. Design governance rules for Development and Production environments.

**Cost Warning:** Azure Policy, RBAC, and resource locks generally do not have separate charges for basic use, but related Azure resources and governance services may have costs depending on the configuration.

## Conclusion

Azure Governance helps organizations manage cloud resources securely and consistently.

A DevOps Engineer should understand Management Groups, subscriptions, Resource Groups, RBAC, Azure Policy, resource locks, and tagging.
