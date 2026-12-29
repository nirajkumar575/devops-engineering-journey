# Azure Container Apps

## 1. What Is Azure Container Apps?

Azure Container Apps is a fully managed serverless container platform provided by Microsoft Azure.

It allows developers to deploy containerized applications without managing the underlying Kubernetes infrastructure.

It is useful for:
- Microservices
- Web applications
- Background processing
- APIs
- Event-driven applications
- Containerized workloads

## 2. Why Use Azure Container Apps?

Managing Kubernetes clusters requires knowledge of:
- Cluster administration
- Nodes
- Networking
- Kubernetes deployments
- Scaling
- Security
- Monitoring

Azure Container Apps simplifies container deployment by managing much of the underlying infrastructure.

## 3. How Azure Container Apps Works

```text
Developer
    |
    v
Docker Application
    |
    v
Container Registry
    |
    v
Azure Container Apps
    |
    v
Application Endpoint
    |
    v
Users
```

The developer builds a container image, stores it in a registry, and deploys it to Azure Container Apps.

## 4. Important Components

### Container App

A container app is the application resource that runs one or more containers.

### Container Apps Environment

An environment provides a secure boundary for container apps.

Applications in the same environment can share networking and observability configurations.

### Revisions

A revision is an immutable snapshot of a container app version.

When the application configuration or container image changes, Azure can create a new revision.

### Replicas

Replicas are running instances of a revision.

Azure Container Apps can scale the number of replicas based on configured scaling rules.

### Ingress

Ingress controls how traffic reaches a container app.

It supports external and internal access configurations.

## 5. Azure Container Apps Architecture

```text
              Internet
                  |
                  v
             Ingress
                  |
                  v
          Azure Container App
                  |
          +-------+-------+
          |               |
          v               v
       Replica 1       Replica 2
          |               |
          +-------+-------+
                  |
                  v
             Application
```

## 6. Scaling in Azure Container Apps

Azure Container Apps supports automatic scaling.

Scaling can be based on:
- HTTP traffic
- CPU utilization
- Memory utilization
- Event-driven rules
- Supported external scaling sources

It uses KEDA-based event-driven scaling capabilities.

Scale-to-zero is supported for applicable configurations and workload profiles.

## 7. Revisions and Traffic Splitting

Azure Container Apps supports multiple revisions.

Traffic can be distributed between revisions.

Example:

```text
              Incoming Traffic
                     |
             +-------+-------+
             |               |
             v               v
        Revision A      Revision B
           80%              20%
```

This is useful for testing a new application version before directing all traffic to it.

## 8. Azure Container Apps vs AKS vs App Service

| Feature | Container Apps | AKS | App Service |
|---|---|---|---|
| Main Purpose | Managed container applications | Kubernetes orchestration | Web applications and APIs |
| Kubernetes Management | Managed by Azure | Cluster responsibility shared with Azure | Not required |
| Container Support | Yes | Yes | Yes |
| Scaling | Automatic | Kubernetes-based | App Service scaling |
| Control | Application-focused | High Kubernetes control | Platform-focused |
| Best For | Microservices and containers | Complex Kubernetes workloads | Web applications and APIs |

## 9. Deploying a Container App Using Azure CLI

First, sign in:

```bash
az login
```

Select your subscription:

```bash
az account show
```

Register the required resource provider if it is not already registered:

```bash
az provider register --namespace Microsoft.App
```

Check its registration status:

```bash
az provider show --namespace Microsoft.App --query registrationState -o tsv
```

Register the Log Analytics provider if needed:

```bash
az provider register --namespace Microsoft.OperationalInsights
```

A typical deployment uses the following Azure CLI command:

```bash
az containerapp up \
  --name my-container-app \
  --resource-group DevOps-Practice-RG \
  --location centralindia \
  --image mcr.microsoft.com/k8se/quickstart:latest \
  --ingress external \
  --target-port 80
```

This command can create or use supporting resources, such as a Container Apps environment and registry, depending on the deployment configuration.

Always verify the image, region, resource requirements, and current CLI support before deployment.

## 10. CI/CD with GitHub Actions

Azure Container Apps can be integrated with GitHub Actions.

Example pipeline:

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
Build Docker Image
    |
    v
Push to Azure Container Registry
    |
    v
Deploy to Azure Container Apps
    |
    v
Monitor Application
```

A DevOps Engineer should understand:
- Docker image builds
- Container registry authentication
- GitHub Actions workflows
- Azure authentication
- Revision management
- Deployment rollback
- Monitoring and alerts

## 11. Monitoring Azure Container Apps

Use Azure Monitor and Log Analytics to monitor:

| Area | Purpose |
|---|---|
| Application Logs | Application troubleshooting |
| System Logs | Platform-related events |
| Replica Count | Number of running instances |
| CPU Usage | Processor consumption |
| Memory Usage | Memory consumption |
| Request Metrics | Incoming application traffic |
| Revision Status | Deployment health |

## 12. Security Best Practices

- Use Managed Identity wherever supported.
- Store secrets securely.
- Prefer private container registries.
- Use trusted container images.
- Scan images for vulnerabilities.
- Configure ingress carefully.
- Apply least-privilege RBAC.
- Use private networking when required.
- Keep base images and dependencies updated.

## 13. Common Production Issues

| Issue | Possible Cause |
|---|---|
| Container fails to start | Incorrect image or startup command |
| Application unavailable | Ingress or port configuration |
| Image pull failure | Registry authentication issue |
| High memory usage | Application memory leak |
| Unexpected scaling | Incorrect scaling rules |
| Deployment failure | Invalid configuration or image |

## 14. Interview Questions

**Q1. What is Azure Container Apps?**

It is a managed platform for running containerized applications without directly managing Kubernetes clusters.

**Q2. What is a Container Apps Environment?**

It provides a shared secure boundary for container apps, including networking and observability configurations.

**Q3. What is a revision?**

A revision is an immutable snapshot of an application version and its configuration.

**Q4. What is KEDA?**

KEDA is Kubernetes-based Event Driven Autoscaling technology used to scale workloads based on events and metrics.

**Q5. What is the difference between Azure Container Apps and AKS?**

Container Apps simplifies running containerized applications, while AKS provides Kubernetes cluster capabilities and greater control over orchestration.

**Q6. What is ingress?**

Ingress controls incoming network traffic to a container application.

**Q7. Can Azure Container Apps scale automatically?**

Yes. It supports automatic scaling using HTTP traffic, resource metrics, and supported event-driven scaling rules.

## 15. Future Practical Lab

In a future lab, we will:

1. Build a Docker image.
2. Push it to Azure Container Registry.
3. Create a Container Apps environment.
4. Deploy a container app.
5. Configure ingress.
6. Configure scaling rules.
7. Deploy a new revision.
8. Monitor logs and metrics.
9. Automate deployment using GitHub Actions.

**Cost Warning:** Container Apps, supporting environments, registries, networking, and monitoring may incur charges. Check the selected workload profile and current pricing before deployment. Delete unused resources after practice.

## Conclusion

Azure Container Apps is an important service for modern container-based applications.

A DevOps Engineer should understand container deployment, revisions, scaling, CI/CD, monitoring, and security.
