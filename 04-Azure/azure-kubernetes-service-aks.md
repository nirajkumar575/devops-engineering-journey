# Azure Kubernetes Service (AKS)

## 1. Introduction

Azure Kubernetes Service (AKS) is a managed Kubernetes service provided by Microsoft Azure.

It helps organizations deploy, manage, and scale containerized applications.

AKS reduces the operational effort of managing Kubernetes control-plane infrastructure.

## 2. What is Kubernetes?

Kubernetes is an open-source container orchestration platform.

It helps automate:

- Container deployment
- Application scaling
- Load balancing
- Container recovery
- Application updates
- Service discovery

Example:

```text
Developer
    |
    |
Docker Image
    |
    |
Kubernetes Cluster
    |
    |
Application Pods
    |
    |
Users
```

## 3. What is AKS?

AKS is Azure's managed Kubernetes platform.

Microsoft manages the Kubernetes control plane, while you manage your worker-node infrastructure and workloads according to your cluster configuration.

### Key Benefits

1. Managed Kubernetes control plane.
2. Automated application deployment.
3. Horizontal scaling.
4. Integration with Azure Container Registry.
5. Integration with Azure Monitor.
6. Support for CI/CD pipelines.
7. Integration with Azure networking and identity services.

## 4. AKS Architecture

```text
              Azure Kubernetes Service
                         |
              -----------------------
              |                     |
        Control Plane           Node Pool
        (Managed by             (Worker Nodes)
         Azure)                      |
                                     |
                              ----------------
                              |              |
                           Node 1         Node 2
                              |              |
                           -------        -------
                           |     |        |     |
                          Pod   Pod      Pod   Pod
```

The control plane manages cluster operations.

Worker nodes run application workloads inside Pods.

## 5. Important AKS Components

| Component | Purpose |
|---|---|
| Cluster | Complete Kubernetes environment |
| Control Plane | Manages cluster operations |
| Node Pool | Group of worker nodes |
| Node | Machine that runs workloads |
| Pod | Smallest deployable Kubernetes unit |
| Deployment | Manages application replicas and updates |
| Service | Provides stable network access to Pods |
| Namespace | Organizes cluster resources |
| Ingress | Manages HTTP/HTTPS application routing |

## 6. AKS and Azure Container Registry

AKS can pull container images from Azure Container Registry.

Example architecture:

```text
GitHub Repository
        |
        |
GitHub Actions
        |
        |
Docker Build
        |
        |
Azure Container Registry
        |
        |
Azure Kubernetes Service
        |
        |
Application Pods
```

This architecture is commonly used in Azure DevOps environments.

## 7. Create an AKS Cluster Using Azure CLI

**Important:** Creating an AKS cluster can incur significant charges. Do not execute these commands until you have checked the current pricing and your subscription budget.

Login:

```bash
az login
```

Create a resource group:

```bash
az group create \
  --name DevOps-AKS-RG \
  --location centralindia
```

Create an AKS cluster:

```bash
az aks create \
  --resource-group DevOps-AKS-RG \
  --name my-aks-cluster \
  --node-count 1 \
  --generate-ssh-keys
```

This is a basic example. Production clusters require appropriate choices for networking, identity, security, availability, and node sizing.

## 8. Connect to AKS

Get cluster credentials:

```bash
az aks get-credentials \
  --resource-group DevOps-AKS-RG \
  --name my-aks-cluster
```

Check cluster nodes:

```bash
kubectl get nodes
```

Check running Pods:

```bash
kubectl get pods --all-namespaces
```

Check cluster information:

```bash
kubectl cluster-info
```

## 9. Deploy an Application to AKS

Create a sample NGINX deployment:

```bash
kubectl create deployment nginx \
  --image=nginx:latest
```

Check deployment:

```bash
kubectl get deployments
```

Check Pods:

```bash
kubectl get pods
```

Expose the application:

```bash
kubectl expose deployment nginx \
  --port=80 \
  --type=LoadBalancer
```

Check the service:

```bash
kubectl get services
```

An external IP may take time to appear. A LoadBalancer service can create billable Azure networking resources.

## 10. Scaling Applications

Scale an application to three replicas:

```bash
kubectl scale deployment nginx \
  --replicas=3
```

Verify:

```bash
kubectl get pods
```

Kubernetes will attempt to maintain the requested number of replicas.

## 11. Updating Applications

Update the container image:

```bash
kubectl set image deployment/nginx \
  nginx=nginx:1.27
```

Check rollout status:

```bash
kubectl rollout status deployment/nginx
```

View rollout history:

```bash
kubectl rollout history deployment/nginx
```

Rollback:

```bash
kubectl rollout undo deployment/nginx
```

## 12. AKS Monitoring

AKS integrates with Azure Monitor.

Important monitoring areas include:

- Node CPU and memory
- Pod CPU and memory
- Container logs
- Application performance
- Cluster health
- Kubernetes events

Useful commands:

```bash
kubectl top nodes
```

```bash
kubectl top pods
```

These commands require the Kubernetes Metrics Server to be available.

## 13. AKS Security Best Practices

1. Use Microsoft Entra ID integration.
2. Apply Kubernetes RBAC.
3. Use managed identities and workload identity where appropriate.
4. Store secrets securely.
5. Use private clusters when required.
6. Restrict network access.
7. Scan container images.
8. Keep Kubernetes versions supported and updated.
9. Use Network Policies where appropriate.
10. Monitor cluster activity and security events.

## 14. AKS vs Self-Managed Kubernetes

| Feature | AKS | Self-Managed Kubernetes |
|---|---|---|
| Control Plane | Managed by Azure | Managed by customer |
| Infrastructure | Azure-managed service | Customer-managed |
| Maintenance | Reduced operational effort | More manual work |
| Azure Integration | Native | Requires configuration |
| Control | Managed-service limitations | Greater control |
| Operations | Simplified | More responsibility |

## 15. Common Troubleshooting

| Problem | Possible Cause |
|---|---|
| Pod stuck in Pending | Insufficient cluster resources or scheduling constraints |
| ImagePullBackOff | Image or registry authentication issue |
| CrashLoopBackOff | Application repeatedly crashes |
| Service unavailable | Service selector or networking issue |
| Node NotReady | Node health or infrastructure problem |
| kubectl connection failure | Incorrect credentials or connectivity issue |

Useful commands:

```bash
kubectl describe pod <pod-name>
```

```bash
kubectl logs <pod-name>
```

```bash
kubectl get events --sort-by=.metadata.creationTimestamp
```

```bash
kubectl describe node <node-name>
```

## 16. Interview Questions and Answers

**Q1. What is Azure Kubernetes Service?**

AKS is a managed Kubernetes service from Microsoft Azure used to deploy and manage containerized applications.

**Q2. What is the main advantage of AKS?**

Azure manages the Kubernetes control plane, reducing the operational effort required to operate Kubernetes.

**Q3. What is a Node Pool?**

A Node Pool is a group of Kubernetes worker nodes with a common configuration.

**Q4. What is a Pod?**

A Pod is the smallest deployable unit in Kubernetes and can contain one or more containers.

**Q5. How does AKS connect to ACR?**

AKS can authenticate to ACR using an appropriately authorized identity and pull container images.

**Q6. What is kubectl?**

kubectl is the command-line tool used to communicate with and manage Kubernetes clusters.

**Q7. How do you scale an application in AKS?**

You can scale a Deployment by changing its replica count or configure a Horizontal Pod Autoscaler.

**Q8. How do you troubleshoot a failing Pod?**

Use `kubectl describe pod`, `kubectl logs`, and Kubernetes events to investigate the issue.

**Q9. What is the difference between AKS and Kubernetes?**

Kubernetes is the orchestration platform; AKS is Microsoft's managed service for running Kubernetes on Azure.

## 17. Practical Lab (Future)

We will perform the following tasks:

1. Create an AKS cluster.
2. Connect using Azure Cloud Shell.
3. Deploy an NGINX application.
4. Inspect Pods and Deployments.
5. Expose an application using a Service.
6. Scale the application.
7. Update the container image.
8. Perform a rollback.
9. Integrate AKS with ACR.
10. Monitor cluster resources.

**Cost Warning:** AKS worker nodes, networking, storage, and related resources can incur charges. Review the current Azure pricing and delete the cluster and associated resources after the lab if they are no longer needed.

## 18. Summary

- AKS is Azure's managed Kubernetes service.
- Kubernetes manages containerized applications.
- Pods run application containers.
- Deployments manage replicas and updates.
- Services provide stable network access.
- ACR stores container images for AKS.
- Azure Monitor helps monitor cluster health.

**DevOps Engineer Tip:** Understand the complete workflow:

Docker → ACR → AKS → Monitoring

This is an important real-world Azure DevOps skill.
