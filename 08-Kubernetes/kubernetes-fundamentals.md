# Kubernetes Fundamentals

## 1. What is Kubernetes?

Kubernetes (K8s) is an open-source container orchestration platform.

It automates the deployment, scaling, and management of containerized applications.

## 2. Why Do We Use Kubernetes?

- Automates container deployment.
- Manages application scaling.
- Provides self-healing capabilities.
- Supports load balancing and service discovery.
- Helps manage containerized applications.
- Supports rolling updates and rollbacks.

## 3. What is Container Orchestration?

Container orchestration is the automated management of containerized applications.

It includes:
- Container deployment.
- Scaling.
- Networking.
- Load balancing.
- Monitoring.
- Recovery of failed workloads.

## 4. Kubernetes Architecture

Kubernetes architecture consists of two main parts:

### A. Control Plane

The Control Plane manages the Kubernetes cluster.

Important components:

**API Server**
- Exposes the Kubernetes API.
- Receives and processes cluster requests.

**etcd**
- Stores Kubernetes cluster state and configuration data.

**Scheduler**
- Selects suitable worker nodes for newly created Pods.

**Controller Manager**
- Runs controllers that maintain the desired cluster state.

### B. Worker Nodes

Worker Nodes run application workloads.

Important components:

**Kubelet**
- Ensures that Pods assigned to a node are running as expected.

**Kube-proxy**
- Implements network rules for Kubernetes Services where applicable.

**Container Runtime**
- Runs containers, for example containerd or CRI-O.

## 5. Important Kubernetes Components

| Component | Purpose |
|---|---|
| Cluster | Group of machines running Kubernetes |
| Node | Machine in a Kubernetes cluster |
| Pod | Smallest deployable Kubernetes unit |
| Deployment | Manages replicated Pods and updates |
| Service | Provides network access to Pods |
| ConfigMap | Stores non-sensitive configuration |
| Secret | Stores sensitive configuration data |
| Namespace | Organizes cluster resources |

## 6. What is a Pod?

A Pod is the smallest deployable unit in Kubernetes.

A Pod can contain one or more containers that share network and storage resources.

## 7. What is a Deployment?

A Deployment manages application Pods.

It supports:
- Replica management.
- Rolling updates.
- Rollbacks.
- Desired state management.

## 8. What is a Kubernetes Service?

A Service provides a stable network endpoint to access a group of Pods.

Common Service types:

- ClusterIP
- NodePort
- LoadBalancer
- ExternalName

## 9. Docker vs Kubernetes

| Docker | Kubernetes |
|---|---|
| Container platform | Container orchestration platform |
| Builds and runs containers | Manages containerized workloads |
| Docker Engine runs containers | Uses a supported container runtime |
| Docker Compose manages multi-container apps | Kubernetes manages cluster workloads |

## 10. Important Kubernetes Commands

```bash
# Check Kubernetes client version
kubectl version --client

# Display cluster information
kubectl cluster-info

# List cluster nodes
kubectl get nodes

# List Pods
kubectl get pods

# List Deployments
kubectl get deployments

# List Services
kubectl get services

# List all resources in a namespace
kubectl get all

# Describe a Pod
kubectl describe pod POD_NAME
```

## 11. Kubernetes in DevOps

Kubernetes is used for:

- Microservices deployment.
- Container orchestration.
- Application scaling.
- High availability.
- Rolling deployments.
- Cloud-native applications.
- Production workload management.

## 12. Kubernetes Interview Questions

**Q1. What is Kubernetes?**

Kubernetes is an open-source platform for automating containerized application deployment, scaling, and management.

**Q2. What is a Pod?**

A Pod is the smallest deployable unit in Kubernetes.

**Q3. What is a Node?**

A Node is a machine that runs Kubernetes workloads.

**Q4. What is a Deployment?**

A Deployment manages replicated Pods and supports rolling updates and rollbacks.

**Q5. What is etcd?**

etcd is a distributed key-value store used to store Kubernetes cluster state.

**Q6. What is kubelet?**

Kubelet is an agent that runs on each node and manages assigned Pods.

**Q7. What is kubectl?**

kubectl is the command-line tool used to interact with Kubernetes clusters.

## 13. Practical Lab

Practical implementation will be covered later:

- Install kubectl.
- Create a Kubernetes cluster.
- Explore cluster nodes.
- Create Pods.
- Create Deployments.
- Expose applications using Services.
- Scale applications.
