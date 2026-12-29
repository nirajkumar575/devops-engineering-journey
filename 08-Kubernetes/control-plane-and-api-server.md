# Kubernetes Control Plane and API Server

## 1. What is Kubernetes Control Plane?

The Kubernetes Control Plane is responsible for managing the overall state of a Kubernetes cluster.

It makes decisions about scheduling, workload management, and cluster operations.

The Control Plane includes these major components:

1. API Server
2. etcd
3. Scheduler
4. Controller Manager
5. Cloud Controller Manager (when required)

## 2. Kubernetes Architecture

```text
              Kubernetes Cluster
                      |
              Control Plane
                      |
       +--------------+--------------+
       |              |              |
   API Server      Scheduler     Controller
       |                          Manager
       |
      etcd
       |
  Worker Nodes
       |
  +----+----------------+
  |                     |
Node 1                Node 2
  |                     |
Pods                  Pods
```

The API Server is the main communication interface for the Kubernetes Control Plane.

## 3. API Server

The API Server is the central management component of Kubernetes.

It receives and processes API requests from:

- kubectl
- Kubernetes Dashboard
- CI/CD pipelines
- Kubernetes controllers
- Other applications

Example:

When you execute:

```bash
kubectl get pods
```

kubectl sends a request to the Kubernetes API Server.

The API Server authenticates and authorizes the request, processes it, and returns the result.

## 4. etcd

etcd is a distributed key-value store used by Kubernetes to store cluster state and configuration data.

It stores information such as:

- Kubernetes resource configurations
- Pod and Deployment state
- Secrets and ConfigMaps
- Cluster metadata

Important:

etcd is critical to Kubernetes cluster recovery. Regular backups are important.

## 5. kube-scheduler

The Scheduler decides which Node should run a newly created Pod.

It considers factors such as:

- Available CPU and memory.
- Resource requests.
- Node selectors and affinity.
- Taints and tolerations.
- Scheduling constraints.

Example:

A Pod requests 1 CPU and 2 GiB memory.

The Scheduler evaluates eligible Nodes and selects one that satisfies the scheduling requirements.

## 6. kube-controller-manager

The Controller Manager runs Kubernetes controllers.

Controllers continuously compare the desired state with the actual state.

Example:

Desired state:
- Three application replicas.

Actual state:
- Only two Pods are running.

The Deployment and ReplicaSet controllers work to create another Pod to reach the desired state.

## 7. cloud-controller-manager

The Cloud Controller Manager integrates Kubernetes with supported cloud infrastructure.

It can manage cloud-specific resources such as:

- Load Balancers
- Node information
- Cloud routes
- Storage-related integrations, depending on the implementation

It is relevant to cloud-hosted Kubernetes environments such as AKS, EKS, and GKE.

## 8. Worker Node Components

Worker Nodes run application workloads.

Important components include:

### kubelet

An agent that runs on each Node and communicates with the API Server.

It ensures that Pods assigned to the Node are running as specified.

### kube-proxy

A network component that maintains network rules for Kubernetes Services in many cluster configurations.

Some Kubernetes networking implementations replace kube-proxy functionality.

### Container Runtime

The software responsible for running containers.

Examples:
- containerd
- CRI-O

## 9. How a Kubernetes Request Works

Suppose you create a Deployment:

```bash
kubectl create deployment nginx --image=nginx
```

The process:

```text
Developer
   |
   v
kubectl
   |
   v
API Server
   |
   v
Authentication and Authorization
   |
   v
Admission Control
   |
   v
etcd Stores Desired State
   |
   v
Deployment Controller
   |
   v
ReplicaSet Controller
   |
   v
Scheduler Selects Node
   |
   v
kubelet
   |
   v
Container Runtime
   |
   v
Container Starts
```

This is a simplified workflow. Kubernetes controllers and components communicate continuously rather than executing as one strictly linear sequence.

## 10. Important Kubernetes Commands

Check cluster information:

```bash
kubectl cluster-info
```

List Nodes:

```bash
kubectl get nodes
```

Check system Pods:

```bash
kubectl get pods -n kube-system
```

Check all Namespaces:

```bash
kubectl get namespaces
```

View API resources:

```bash
kubectl api-resources
```

View API versions:

```bash
kubectl api-versions
```

Check Kubernetes client and server versions:

```bash
kubectl version
```

## 11. Managed Kubernetes: AKS, EKS and GKE

Cloud providers offer managed Kubernetes services.

| Platform | Provider |
|---|---|
| AKS | Microsoft Azure |
| EKS | Amazon Web Services |
| GKE | Google Cloud |

In managed Kubernetes, the cloud provider manages important Control Plane infrastructure.

The customer remains responsible for application workloads, configurations, access policies, and other cluster responsibilities according to the service model.

## 12. Best Practices

1. Protect API Server access.
2. Use RBAC for authorization.
3. Enable secure authentication.
4. Back up etcd regularly where you manage it.
5. Monitor Control Plane health.
6. Restrict unnecessary administrative access.
7. Keep Kubernetes components supported and updated.
8. Use managed Kubernetes when appropriate.

## 13. Interview Questions

**Q1. What is the Kubernetes Control Plane?**

It manages the overall state and operations of a Kubernetes cluster.

**Q2. What is the API Server?**

It is the central interface through which Kubernetes components and clients communicate with the cluster.

**Q3. What is etcd?**

It is a distributed key-value store that stores Kubernetes cluster state and configuration.

**Q4. What does kube-scheduler do?**

It selects an appropriate Node for newly created Pods.

**Q5. What is the role of kubelet?**

It ensures that Pods assigned to its Node are running as specified.

**Q6. What is kube-proxy?**

It maintains network rules for Service communication in many Kubernetes networking configurations.

**Q7. What is the difference between Control Plane and Worker Node?**

The Control Plane manages the cluster, while Worker Nodes run application workloads.

## 14. Practical Lab (For Future Practice)

1. Connect to a Kubernetes cluster.
2. Run `kubectl cluster-info`.
3. Check Nodes.
4. Inspect the `kube-system` Namespace.
5. Explore available API resources.
6. Create a Deployment.
7. Observe how Pods are scheduled.
8. Review cluster events.

## Conclusion

The Kubernetes Control Plane manages the cluster, while Worker Nodes run application workloads. Understanding API Server, etcd, Scheduler, Controllers, and kubelet is essential for Kubernetes administration and DevOps engineering.
