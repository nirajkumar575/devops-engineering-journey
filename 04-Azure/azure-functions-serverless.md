# Azure Functions and Serverless Computing

## 1. What Is Serverless Computing?

Serverless computing is a cloud computing model where developers can run code without managing servers, operating systems, or infrastructure.

The cloud provider manages the underlying infrastructure.

**Important:** Serverless does not mean there are no servers. It means the cloud provider manages them.

## 2. What Is Azure Functions?

Azure Functions is an event-driven serverless compute service provided by Microsoft Azure.

It allows developers to execute small pieces of code when specific events occur.

Examples:
- Run code when a file is uploaded.
- Process messages from a queue.
- Execute scheduled tasks.
- Respond to HTTP requests.
- Automate background operations.

## 3. How Azure Functions Work

An Azure Function generally works through three components:

1. Trigger: Defines when the function executes.
2. Function: Contains the application code.
3. Binding: Connects the function to other Azure services for input or output.

Example:

```text
HTTP Request
     |
     v
Azure Function
     |
     v
Process Request
     |
     v
Return Response
```

## 4. Types of Azure Functions Triggers

| Trigger | Purpose |
|---|---|
| HTTP Trigger | Executes when an HTTP request arrives |
| Timer Trigger | Executes on a schedule |
| Blob Trigger | Executes when a blob changes |
| Queue Trigger | Executes when a queue message arrives |
| Service Bus Trigger | Executes when a Service Bus message arrives |
| Event Grid Trigger | Executes when an event is received |

## 5. Azure Functions Hosting Plans

Azure Functions supports different hosting options.

| Hosting Plan | Description |
|---|---|
| Flex Consumption | Serverless hosting with flexible scaling |
| Consumption | Serverless, scales based on demand |
| Premium | Enhanced performance and scaling features |
| Dedicated | Runs on an App Service Plan |
| Container Apps | Runs Functions in a container-based environment |

Choose a hosting plan based on workload, scaling, networking, and performance requirements.

## 6. Azure Functions vs Azure Virtual Machines

| Feature | Azure Functions | Azure VM |
|---|---|---|
| Infrastructure | Managed by Azure | Managed by user |
| Scaling | Event-driven scaling | Configure scaling |
| Server Management | Minimal | Required |
| Execution | Event-driven | Continuous or scheduled |
| Billing | Depends on hosting plan and usage | VM resources and running time |
| Best For | Background tasks and event processing | Full server control and long-running applications |

## 7. Azure Functions with DevOps

Azure Functions can be integrated into a CI/CD pipeline.

Example workflow:

```text
Developer
    |
    v
GitHub Repository
    |
    v
GitHub Actions
    |
    v
Build and Test
    |
    v
Deploy to Azure Functions
    |
    v
Monitor with Application Insights
```

A DevOps Engineer may be responsible for:

- Automating deployments.
- Managing application settings.
- Securing secrets.
- Configuring monitoring.
- Managing infrastructure using Terraform or Bicep.
- Troubleshooting function execution failures.

## 8. Create an Azure Function App Using Azure CLI

First, sign in to Azure:

```bash
az login
```

Check your active subscription:

```bash
az account show
```

List available Function App locations:

```bash
az functionapp list-flexconsumption-locations
```

The exact deployment steps depend on the chosen runtime, hosting plan, storage configuration, and region.

Before creating resources, check current pricing and available runtime support.

## 9. Monitoring Azure Functions

Azure Functions can be monitored using:

- Azure Monitor
- Application Insights
- Log Analytics Workspace
- Function execution logs
- Metrics and alerts

Useful things to monitor:

| Metric | Purpose |
|---|---|
| Function Execution Count | Number of executions |
| Execution Duration | Time taken by functions |
| Failed Executions | Failed function runs |
| Memory Usage | Resource consumption |
| HTTP Response Codes | API request status |

## 10. Security Best Practices

- Use Managed Identity wherever supported.
- Store secrets in Azure Key Vault.
- Apply least-privilege RBAC.
- Secure HTTP endpoints with appropriate authentication.
- Use private networking when required.
- Avoid storing credentials directly in source code.
- Monitor function execution and access logs.

## 11. Common Production Issues

| Issue | Possible Cause |
|---|---|
| Function not executing | Trigger configuration problem |
| HTTP 500 error | Application exception |
| Timeout | Function execution taking too long |
| Storage connection failure | Incorrect connection configuration |
| Deployment failure | Build or runtime mismatch |
| High execution cost | Unexpected execution volume or hosting configuration |

## 12. Interview Questions

**Q1. What is Azure Functions?**

Azure Functions is an event-driven serverless compute service used to execute code without managing the underlying server infrastructure.

**Q2. What is a trigger?**

A trigger defines the event that starts an Azure Function.

**Q3. What is an HTTP Trigger?**

It executes an Azure Function when an HTTP request is received.

**Q4. What is a Timer Trigger?**

It executes a function automatically according to a configured schedule.

**Q5. What is the difference between Azure Functions and Azure App Service?**

Azure Functions is primarily designed for event-driven execution, while Azure App Service is designed to host web applications and APIs.

**Q6. How can you monitor Azure Functions?**

Using Azure Monitor, Application Insights, metrics, logs, and alerts.

**Q7. How do you secure secrets in Azure Functions?**

Use Azure Key Vault and Managed Identity instead of hardcoding secrets.

## 13. Future Practical Lab

In a future lab, we will:

1. Create an Azure Function App.
2. Create an HTTP-triggered function.
3. Deploy code from GitHub.
4. Configure application settings.
5. Integrate Application Insights.
6. Create monitoring alerts.
7. Automate deployment using GitHub Actions.

**Cost Warning:** Azure Functions hosting, storage, monitoring, and related resources may incur charges. Check pricing before deployment and delete unused resources after practice.

## Conclusion

Azure Functions is an important serverless service for modern cloud applications.

A DevOps Engineer should understand its deployment, automation, monitoring, scaling, and security.
