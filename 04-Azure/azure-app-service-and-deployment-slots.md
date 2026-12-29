# Azure App Service and Deployment Slots

## 1. Introduction

Azure App Service is a Platform as a Service (PaaS) offering from Microsoft Azure.

It allows developers to host web applications, REST APIs, and backend services without managing the underlying virtual machines.

Azure App Service supports:

- ASP.NET Core
- Node.js
- Python
- Java
- PHP
- Custom containers

## 2. What is Azure App Service?

Azure App Service provides a managed environment to deploy and run web applications.

Microsoft manages much of the underlying infrastructure, including operating system maintenance and platform updates.

### Example

Suppose you have an ASP.NET Core application.

Instead of manually configuring a virtual machine, installing .NET, configuring IIS, and managing the server, you can deploy the application directly to Azure App Service.

```text
Developer
    |
    |
GitHub Repository
    |
    |
CI/CD Pipeline
    |
    |
Azure App Service
    |
    |
Users access the application
```

## 3. Important App Service Features

| Feature | Purpose |
|---|---|
| Managed Hosting | Hosts applications without managing servers |
| Auto Scaling | Adjusts application capacity |
| Custom Domains | Connects your own domain |
| SSL/TLS | Secures application traffic |
| Deployment Slots | Supports safer application releases |
| Monitoring | Integrates with Azure Monitor and Application Insights |
| CI/CD | Supports automated deployments |

## 4. App Service Plan

An App Service Plan defines the compute resources used by your application.

It determines:

- Operating system
- Region
- Pricing tier
- CPU and memory capacity
- Scaling capabilities

### Common Pricing Tiers

| Tier | Typical Use |
|---|---|
| Free (F1) | Learning and basic testing |
| Shared (D1) | Shared hosting |
| Basic (B1, B2, B3) | Basic production workloads |
| Standard (S1, S2, S3) | Production applications |
| Premium (P1v3, P2v3, etc.) | Higher-performance workloads |

Availability and features depend on the selected operating system, region, and current Azure offering.

**Important:** Free and shared tiers have limitations. Always check current pricing and feature availability before selecting a plan.

## 5. App Service vs Virtual Machine

| Feature | App Service | Virtual Machine |
|---|---|---|
| Service Type | PaaS | IaaS |
| Server Management | Mostly managed by Azure | Managed by customer |
| OS Management | Azure manages platform OS | Customer manages guest OS |
| Deployment | Simplified | More manual configuration |
| Infrastructure Control | Limited | High |
| Maintenance | Less operational work | More operational work |

**Interview Tip:** Choose App Service when you want managed web hosting. Choose a VM when you need greater control over the operating system and infrastructure.

## 6. What are Deployment Slots?

Deployment Slots are separate live environments within an Azure App Service.

For example:

- Production
- Staging
- Testing

You can deploy a new application version to the staging slot and test it before swapping it into production.

### Deployment Slot Architecture

```text
             Azure App Service
                     |
          -----------------------
          |                     |
      Production              Staging
          |                     |
     Live Version          New Version
          |                     |
          -----------------------
                     |
                Slot Swap
                     |
             Updated Production
```

## 7. Benefits of Deployment Slots

1. Test new versions before production release.
2. Reduce deployment downtime.
3. Support safer application releases.
4. Allow quick rollback through another swap when appropriate.
5. Separate production and staging configurations.

**Important:** Deployment slots are not available in every App Service pricing tier. Check the selected tier before planning a slot-based deployment.

## 8. What is Slot Swap?

Slot Swap exchanges the application content and selected configuration between two deployment slots.

### Example

Before swap:

```text
Production = Version 1
Staging    = Version 2
```

After swap:

```text
Production = Version 2
Staging    = Version 1
```

The new version becomes available in production.

Some settings are slot-specific and remain with their respective slots during a swap. Review slot settings, connection strings, and application configuration before performing a production swap.

## 9. Deployment Methods

Azure App Service supports multiple deployment methods:

- GitHub Actions
- Azure DevOps Pipelines
- ZIP Deploy
- Local Git deployment
- Deployment through supported IDE tools
- Container image deployment

### CI/CD Workflow

```text
Developer
    |
    |
Git Push
    |
    |
GitHub Actions
    |
    |
Build Application
    |
    |
Run Tests
    |
    |
Deploy to Staging
    |
    |
Test Application
    |
    |
Swap to Production
```

## 10. Azure CLI Commands

### Login to Azure

```bash
az login
```

### List Resource Groups

```bash
az group list --output table
```

### List App Service Plans

```bash
az appservice plan list --output table
```

### List Web Apps

```bash
az webapp list --output table
```

### Create an App Service Plan

```bash
az appservice plan create \
  --name my-app-service-plan \
  --resource-group DevOps-Practice-RG \
  --location centralindia \
  --sku B1 \
  --is-linux
```

### Create a Web App

```bash
az webapp create \
  --resource-group DevOps-Practice-RG \
  --plan my-app-service-plan \
  --name your-unique-webapp-name \
  --runtime "DOTNETCORE:8.0"
```

Replace `your-unique-webapp-name` with a globally unique name.

Runtime availability can change. Check the supported runtimes for your selected operating system and region.

### List Deployment Slots

```bash
az webapp deployment slot list \
  --name your-unique-webapp-name \
  --resource-group DevOps-Practice-RG \
  --output table
```

### Create a Staging Slot

```bash
az webapp deployment slot create \
  --name your-unique-webapp-name \
  --resource-group DevOps-Practice-RG \
  --slot staging \
  --configuration-source your-unique-webapp-name
```

### Swap Staging with Production

```bash
az webapp deployment slot swap \
  --name your-unique-webapp-name \
  --resource-group DevOps-Practice-RG \
  --slot staging \
  --target-slot production
```

**Warning:** These commands create billable resources or change live application configuration. Do not execute them in a production subscription without reviewing the impact.

## 11. Important DevOps Best Practices

1. Use GitHub Actions or Azure DevOps for automated deployment.
2. Deploy new versions to staging before production.
3. Run automated tests before deployment.
4. Store secrets in Azure Key Vault.
5. Enable HTTPS.
6. Configure Application Insights.
7. Monitor application logs and performance.
8. Use deployment slots for controlled releases.
9. Keep database migrations backward-compatible when using slot swaps.
10. Review App Service Plan costs and scaling settings.

## 12. Common Troubleshooting

| Problem | Possible Cause |
|---|---|
| Application unavailable | Application startup failure |
| HTTP 500 error | Application exception or configuration issue |
| Deployment failed | Build or deployment configuration issue |
| Database connection failed | Incorrect connection string or network restrictions |
| Slot swap failed | Configuration or application health issue |
| Application running slowly | Resource limitations or inefficient code |

Useful Azure CLI commands:

```bash
az webapp log tail \
  --name your-unique-webapp-name \
  --resource-group DevOps-Practice-RG
```

```bash
az webapp show \
  --name your-unique-webapp-name \
  --resource-group DevOps-Practice-RG \
  --output table
```

## 13. Interview Questions and Answers

**Q1. What is Azure App Service?**

Azure App Service is a PaaS service used to host web applications and APIs without managing the underlying server infrastructure.

**Q2. What is an App Service Plan?**

It defines the compute resources, operating system, region, and pricing tier for an App Service application.

**Q3. What is a Deployment Slot?**

A Deployment Slot is a separate application environment used to deploy and test a new version before making it live.

**Q4. What is Slot Swap?**

Slot Swap exchanges application content and selected configuration between two deployment slots.

**Q5. What is the difference between App Service and Azure VM?**

App Service is a managed PaaS service, whereas an Azure VM provides infrastructure-level control and requires more management.

**Q6. How can you deploy a .NET application to Azure App Service?**

You can build and test the application using a CI/CD pipeline and deploy it using GitHub Actions, Azure DevOps, or supported deployment methods.

**Q7. How do you troubleshoot an App Service application?**

Use application logs, Log Stream, Azure Monitor, Application Insights, and deployment logs.

**Q8. Can deployment slots help reduce downtime?**

Yes. Slot swaps can reduce deployment downtime, provided the application and configuration are designed to support the swap safely.

## 14. Practical Lab (Future)

We will perform a hands-on deployment using an ASP.NET Core application.

1. Create an Azure App Service Plan.
2. Create an Azure Web App.
3. Deploy a .NET application from GitHub.
4. Verify the application URL.
5. Configure a staging deployment slot.
6. Deploy an updated version to staging.
7. Test the staging application.
8. Swap staging with production.
9. Verify the production application.

**Cost Warning:** App Service Plans, particularly paid tiers, can incur ongoing charges even when the application receives no traffic. Check pricing and delete unused resources after completing the lab.

## 15. Summary

- Azure App Service is a PaaS hosting service.
- App Service Plans define compute resources and pricing tiers.
- Deployment Slots provide separate deployment environments.
- Slot Swap helps release new versions safely.
- CI/CD automates application deployment.
- Monitoring and logging help maintain application reliability.

**DevOps Engineer Tip:** Learn how to deploy an ASP.NET Core application through GitHub Actions to Azure App Service. This is a valuable real-world DevOps skill.
