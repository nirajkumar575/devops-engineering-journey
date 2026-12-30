# Kubernetes AKS Fundamentals

## 1. What is Azure Kubernetes Service (AKS)?

Azure Kubernetes Service (AKS) is Microsoft's managed Kubernetes service.

It allows organizations to deploy, manage, and scale containerized applications using Kubernetes on Microsoft Azure.

AKS reduces the operational effort required to manage Kubernetes control plane components.

Key features:

- Managed Kubernetes control plane.
- Container orchestration.
- Automatic scaling options.
- Azure Container Registry integration.
- Azure Monitor integration.
- Identity and access management.
- Networking and load balancing.
- Support for Kubernetes workloads.

## 2. Why Use AKS?

Organizations use AKS because it provides:

1. Managed Kubernetes control plane.
2. Integration with Azure services.
3. Application scalability.
4. Automated container orchestration.
5. High availability options.
6. Monitoring and logging integration.
7. Secure identity and access management.
8. CI/CD integration with Azure DevOps and GitHub Actions.

## 3. AKS Architecture

An AKS cluster contains two major components:

### Control Plane

The control plane manages the Kubernetes cluster.

Important components:

- API Server
- Scheduler
- Controller Manager
- etcd

In AKS, Microsoft manages the control plane infrastructure.

### Node Pool

A node pool contains the worker nodes that run application workloads.

Worker nodes run:

- kubelet
- Container Runtime
- kube-proxy or equivalent networking components
- Application Pods

<AsyncImage query="Azure Kubernetes Service AKS architecture control plane node pools pods diagram" aspectRatio="16:9" width="100%"/>

## 4. AKS Node Pools

A Node Pool is a group of Kubernetes nodes with a common configuration.

Types:

### System Node Pool

- Runs critical Kubernetes system workloads.
- Hosts essential cluster services.
- Should have sufficient resources for system components.

### User Node Pool

- Runs application workloads.
- Can be configured with different VM sizes.
- Can be scaled according to application requirements.

Example:

A company can create:

- System Node Pool for Kubernetes system components.
- User Node Pool for frontend applications.
- Another User Node Pool for backend applications.

## 5. AKS Networking

AKS supports different networking configurations.

Important concepts:

- Azure CNI
- Azure CNI Overlay
- Kubenet (legacy; availability depends on cluster and migration support)
- Virtual Network
- Subnets
- Network Security Groups
- Load Balancer
- Ingress Controller

Networking allows Pods, Nodes, and external users to communicate.

## 6. AKS and Azure Container Registry

Azure Container Registry (ACR) stores container images.

AKS pulls images from ACR to run application containers.

Architecture:

```text
Developer
    |
    v
Docker Image
    |
    v
Azure Container Registry
    |
    v
Azure Kubernetes Service
    |
    v
Kubernetes Pods
    |
    v
Running Application
```

AKS needs appropriate permissions to pull private images from ACR.

For a common Microsoft Entra-integrated configuration, the kubelet identity is granted the required registry pull permission. The exact role depends on the registry's permission mode.

## 7. Install Azure CLI

Azure CLI is used to manage Azure resources from the command line.

Check installation:

```bash
az version
```

Login to Azure:

```bash
az login
```

List subscriptions:

```bash
az account list --output table
```

Select a subscription:

```bash
az account set --subscription "SUBSCRIPTION_ID"
```

Check the current subscription:

```bash
az account show --output table
```

## 8. Install kubectl

`kubectl` is the command-line tool used to manage Kubernetes clusters.

Install using Azure CLI:

```bash
az aks install-cli
```

Check version:

```bash
kubectl version --client
```

## 9. Create an AKS Resource Group

A Resource Group is a logical container for Azure resources.

Example:

```bash
az group create \
  --name AKS-Practice-RG \
  --location centralindia
```

Verify:

```bash
az group show \
  --name AKS-Practice-RG \
  --output table
```

## 10. Create an AKS Cluster

Example command:

```bash
az aks create \
  --resource-group AKS-Practice-RG \
  --name my-aks-cluster \
  --node-count 1 \
  --generate-ssh-keys
```

This is a basic learning example, not a production-ready cluster configuration.

Production clusters need appropriate networking, identity, availability, node sizing, security, monitoring, and upgrade planning.

## 11. Connect to AKS Cluster

Download cluster credentials:

```bash
az aks get-credentials \
  --resource-group AKS-Practice-RG \
  --name my-aks-cluster
```

Check cluster information:

```bash
kubectl cluster-info
```

Check nodes:

```bash
kubectl get nodes
```

Check Pods:

```bash
kubectl get pods -A
```

## 12. Connect AKS with ACR

To allow AKS to pull images from ACR, configure the appropriate registry permissions.

For a supported role-assignment configuration:

```bash
az aks update \
  --resource-group AKS-Practice-RG \
  --name my-aks-cluster \
  --attach-acr myuniqueacr12345
```

The identity executing this operation needs permission to create the required role assignment.

For registries using repository-level ABAC permissions, configure the appropriate repository reader role instead of assuming the traditional `AcrPull` role applies.

## 13. Deploy an Application to AKS

Create a file named `deployment.yaml`.

Example:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-deployment
spec:
  replicas: 2
  selector:
    matchLabels:
      app: nginx
  template:
    metadata:
      labels:
        app: nginx
    spec:
      containers:
        - name: nginx
          image: nginx:stable
          ports:
            - containerPort: 80
```

Apply the deployment:

```bash
kubectl apply -f deployment.yaml
```

Check Pods:

```bash
kubectl get pods
```

Check Deployment:

```bash
kubectl get deployments
```

## 14. Expose Application Using LoadBalancer

Create a file named `service.yaml`.

```yaml
apiVersion: v1
kind: Service
metadata:
  name: nginx-service
spec:
  type: LoadBalancer
  selector:
    app: nginx
  ports:
    - port: 80
      targetPort: 80
```

Apply:

```bash
kubectl apply -f service.yaml
```

Check Service:

```bash
kubectl get services
```

When the external IP is provisioned, the application can be accessed using that IP.

Note: A LoadBalancer Service can create billable Azure networking resources.

## 15. Scale an AKS Application

Scale the application replicas:

```bash
kubectl scale deployment nginx-deployment --replicas=3
```

Verify:

```bash
kubectl get pods
```

Scale the node pool using Azure CLI:

```bash
az aks nodepool scale \
  --resource-group AKS-Practice-RG \
  --cluster-name my-aks-cluster \
  --name nodepool1 \
  --node-count 2
```

Replace `nodepool1` with the actual node pool name returned by:

```bash
az aks nodepool list \
  --resource-group AKS-Practice-RG \
  --cluster-name my-aks-cluster \
  --output table
```

## 16. Monitor AKS Cluster

Check cluster details:

```bash
az aks show \
  --resource-group AKS-Practice-RG \
  --name my-aks-cluster \
  --output table
```

Check Nodes:

```bash
kubectl get nodes
```

Check Pods:

```bash
kubectl get pods -A
```

Check resource usage:

```bash
kubectl top nodes
kubectl top pods -A
```

The `kubectl top` commands require a compatible metrics provider.

Azure Monitor and Container Insights can provide additional cluster and workload monitoring capabilities.

## 17. Delete AKS Resources

Cloud resources may generate charges while they exist.

Delete the complete practice resource group after finishing the lab:

```bash
az group delete \
  --name AKS-Practice-RG \
  --yes \
  --no-wait
```

Important:

- Confirm that the resource group contains only resources you intend to delete.
- Deleting an AKS cluster alone may not remove every separately created resource.
- Review related disks, public IPs, registries, and networking resources.

## 18. AKS Best Practices

- Use separate system and user node pools where appropriate.
- Configure resource requests and limits.
- Use managed identities and least-privilege permissions.
- Integrate AKS with Azure Container Registry.
- Enable monitoring and logging.
- Use private cluster networking where required.
- Configure autoscaling based on workload needs.
- Keep Kubernetes versions supported and updated.
- Use secure CI/CD pipelines.
- Protect application secrets.
- Plan backup and disaster recovery.
- Monitor Azure resource costs.

## 19. Interview Questions

**Q1. What is AKS?**

AKS is Microsoft's managed Kubernetes service used to deploy and manage containerized applications.

**Q2. What is the AKS Control Plane?**

It manages cluster operations, scheduling, API requests, and the desired state of Kubernetes resources.

**Q3. What is a Node Pool?**

A Node Pool is a group of Kubernetes worker nodes with a common configuration.

**Q4. What is the difference between System and User Node Pools?**

System Node Pools run critical Kubernetes system workloads, while User Node Pools are primarily intended for application workloads.

**Q5. What is Azure Container Registry?**

ACR is a managed Azure service for storing and managing container images.

**Q6. How do you connect to an AKS cluster?**

Use `az aks get-credentials` to configure kubectl access.

**Q7. How do you check AKS nodes?**

```bash
kubectl get nodes
```

**Q8. How do you deploy an application to AKS?**

Create Kubernetes manifests and apply them using `kubectl apply -f`.

**Q9. How does AKS pull images from a private ACR?**

The cluster's appropriate identity must have permission to pull images from the registry.

**Q10. How do you scale an AKS application?**

Use `kubectl scale deployment` to change the number of application replicas.

## 20. Conclusion

Azure Kubernetes Service simplifies Kubernetes cluster management on Microsoft Azure.

DevOps Engineers should understand AKS architecture, node pools, networking, ACR integration, application deployment, scaling, monitoring, and security.

These skills are important for managing containerized applications in Azure production environments.
