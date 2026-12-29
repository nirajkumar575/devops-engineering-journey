# Terraform Fundamentals

## 1. What is Terraform?

Terraform is an open-source Infrastructure as Code (IaC) tool developed by HashiCorp.

It allows DevOps Engineers to define, provision, and manage infrastructure using configuration files.

Terraform uses HashiCorp Configuration Language (HCL) to describe infrastructure.

### Example

Instead of manually creating an Azure Resource Group through the Azure Portal, we can define it in a Terraform configuration file.

```hcl
resource "azurerm_resource_group" "example" {
  name     = "devops-practice-rg"
  location = "Central India"
}
```

Terraform reads this configuration and can create the Resource Group in Azure.

## 2. What is Infrastructure as Code (IaC)?

Infrastructure as Code is the practice of managing and provisioning infrastructure through machine-readable configuration files.

Infrastructure can include:

- Virtual Machines
- Virtual Networks
- Storage Accounts
- Databases
- Load Balancers
- Firewalls
- Kubernetes Clusters

### Benefits of IaC

- Automation
- Consistency
- Repeatability
- Version Control
- Faster Infrastructure Deployment
- Reduced Manual Errors
- Easier Infrastructure Management

## 3. Types of Infrastructure as Code

There are two major approaches to IaC.

### A. Declarative Approach

In a declarative approach, we define the desired final state of infrastructure.

The tool determines what actions are required to achieve that state.

Example:

```hcl
resource "azurerm_resource_group" "example" {
  name     = "devops-rg"
  location = "Central India"
}
```

We describe what infrastructure we need, not every individual step to create it.

Terraform primarily follows the declarative approach.

### B. Imperative Approach

In an imperative approach, we define the exact sequence of commands or steps required to create infrastructure.

Example:

```bash
az group create \
  --name devops-rg \
  --location centralindia
```

This command explicitly tells Azure CLI to create a Resource Group.

## 4. Terraform vs Manual Infrastructure Management

| Manual Management | Terraform |
|---|---|
| Resources created manually | Resources created through code |
| Repetitive work | Automation |
| Difficult to reproduce | Repeatable configurations |
| More risk of manual errors | Consistent provisioning |
| Changes tracked separately | Code can be tracked in Git |

## 5. Important Terraform Components

### A. Provider

A provider is a plugin that allows Terraform to interact with a platform or service.

Examples:

- Azure Provider: `azurerm`
- AWS Provider: `aws`
- Google Cloud Provider: `google`

### B. Resource

A resource represents an infrastructure object that Terraform can manage.

Examples:

- Azure Resource Group
- Azure Virtual Network
- Azure Storage Account
- Azure Virtual Machine

### C. Configuration File

Terraform configuration is commonly written in `.tf` files.

Example:

`main.tf`

### D. State File

Terraform maintains a state file to track the infrastructure it manages.

Default file:

`terraform.tfstate`

### E. Module

A module is a reusable collection of Terraform configuration files.

Modules help organize and reuse infrastructure code.

## 6. How Terraform Works

Terraform follows this general workflow:

```text
Terraform Configuration
          |
          v
     terraform init
          |
          v
     terraform fmt
          |
          v
   terraform validate
          |
          v
    terraform plan
          |
          v
    terraform apply
          |
          v
   Azure Infrastructure
```

### Explanation

1. Write Terraform configuration files.
2. Initialize required providers and modules.
3. Format the configuration.
4. Validate the configuration.
5. Generate an execution plan.
6. Apply approved infrastructure changes.
7. Terraform updates its state.

## 7. Terraform vs Ansible

| Terraform | Ansible |
|---|---|
| Primarily Infrastructure as Code | Primarily Configuration Management and Automation |
| Provisions infrastructure | Configures systems and automates tasks |
| Declarative configuration | Uses declarative and imperative task execution |
| Uses HCL | Uses YAML playbooks |
| Maintains infrastructure state | Does not use Terraform-style infrastructure state |

Both tools can be used together in DevOps workflows.

## 8. Advantages of Terraform

- Supports multiple cloud providers.
- Automates infrastructure provisioning.
- Uses readable configuration files.
- Supports reusable modules.
- Integrates with Git and CI/CD.
- Helps maintain consistent environments.
- Supports infrastructure change planning.

## 9. Limitations of Terraform

- Requires knowledge of HCL.
- State management needs careful handling.
- Incorrect configuration can affect production infrastructure.
- Provider behavior and features can vary.
- Infrastructure changes may create cloud charges.

## 10. Important Terraform Commands

| Command | Description |
|---|---|
| `terraform init` | Initializes Terraform |
| `terraform fmt` | Formats Terraform files |
| `terraform validate` | Checks configuration validity |
| `terraform plan` | Previews infrastructure changes |
| `terraform apply` | Applies infrastructure changes |
| `terraform destroy` | Destroys managed infrastructure |
| `terraform show` | Displays state or plan information |
| `terraform output` | Displays output values |

## 11. Real-World DevOps Use Case

Suppose a company needs separate development, testing, and production environments in Azure.

Without Terraform:
- Engineers manually create resources.
- Configuration differences can occur.
- Repeating the setup takes time.

With Terraform:
- Infrastructure is defined in code.
- Reusable configurations can be maintained.
- Git can track infrastructure changes.
- Environments can be provisioned consistently.

Production changes should always follow review and approval procedures.

## 12. Interview Questions and Answers

**Q1. What is Terraform?**

Terraform is an open-source Infrastructure as Code tool developed by HashiCorp.

**Q2. What is Infrastructure as Code?**

IaC is the practice of provisioning and managing infrastructure using configuration files.

**Q3. Which language does Terraform use?**

Terraform uses HashiCorp Configuration Language (HCL).

**Q4. What is a Terraform Provider?**

A provider is a plugin that allows Terraform to interact with cloud platforms and other services.

**Q5. What is a Terraform Resource?**

A resource represents an infrastructure object managed by Terraform.

**Q6. What is Terraform State?**

Terraform State tracks the infrastructure managed by Terraform and maps real resources to configuration.

**Q7. What is the difference between Declarative and Imperative approaches?**

Declarative describes the desired final state, whereas imperative describes the steps required to achieve it.

**Q8. Can Terraform manage Azure infrastructure?**

Yes. Terraform uses the AzureRM provider (`azurerm`) to manage Azure resources.

**Q9. What is a Terraform Module?**

A module is a reusable collection of Terraform configuration files.

**Q10. Is Terraform free?**

Terraform is available as an open-source tool. However, the cloud infrastructure created using it may incur charges.

---

**Conclusion:** Terraform helps DevOps Engineers automate infrastructure provisioning and manage cloud resources through Infrastructure as Code.
