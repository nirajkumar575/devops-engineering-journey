# Kubernetes Architecture

## 1. Introduction

Kubernetes follows a distributed architecture consisting of two major parts:

1. Control Plane
2. Worker Nodes

The Control Plane manages the Kubernetes cluster, while Worker Nodes run containerized applications.

Kubernetes uses a declarative approach. We define the desired state, and Kubernetes continuously works to maintain that state.

## 2. Kubernetes Architecture Overview

A Kubernetes Cluster contains:

- Control Plane components.
- Worker Node components.
- Container Runtime.
- Kubernetes API.
- Networking components.
- Application workloads.

### Architecture Diagram

```text
                  Kubernetes Cluster
                         |
             +-----------+-----------+
             |                       |
       Control Plane             Worker Nodes
             |                       |
     +-------+-------+        +------+------+
     |       |       |        |             |
  API      etcd   Scheduler  Worker 1     Worker 2
 Server                     |             |
     |                  +---+---+     +---+---+
     |                  |       |     |       |
 Controller         Kubelet  Kube-proxy Kubelet Kube-proxy
 Manager                |                 |
                    Container          Container
                     Runtime            Runtime
                        |                 |
                      Pods              Pods
```

*Note: This is a simplified conceptual diagram. Actual networking implementations may differ.*

## 3. Control Plane

The Control Plane is responsible for managing the entire Kubernetes Cluster.

It makes global decisions and monitors cluster resources.

Main components:

1. kube-apiserver
2. etcd
3. kube-scheduler
4. kube-controller-manager
5. cloud-controller-manager (when required)

### 3.1 kube-apiserver

The API Server is the central communication point of Kubernetes.

All Kubernetes management operations are processed through the API Server.

Responsibilities:

- Accept API requests.
- Authenticate users and services.
- Authorize requests.
- Validate resource configurations.
- Update cluster state through etcd.
- Provide API access to Kubernetes components.

Example:

When we execute:

```bash
kubectl get pods
```

The kubectl client communicates with the API Server to retrieve Pod information.

### 3.2 etcd

etcd is a distributed key-value database.

It stores Kubernetes cluster state and configuration data.

Responsibilities:

- Store cluster configuration.
- Store resource information.
- Maintain cluster state.
- Support consistent data storage.

Important points:

- etcd is critical for cluster operation.
- Regular backups are important.
- Access must be strictly controlled.
- Sensitive information stored in etcd must be protected using appropriate encryption and access controls.

### 3.3 kube-scheduler

The Scheduler assigns newly created Pods to suitable Worker Nodes.

It considers:

- CPU availability.
- Memory availability.
- Node selectors.
- Affinity and anti-affinity rules.
- Taints and tolerations.
- Scheduling constraints.

Example:

If a Pod requires 2 CPU cores and 4 GB RAM, the Scheduler looks for a suitable Node that satisfies its scheduling requirements.

The Scheduler selects a Node; it does not directly start the containers.

### 3.4 kube-controller-manager

The Controller Manager runs Kubernetes controllers.

Controllers continuously compare:

- Desired state.
- Actual state.

If the actual state does not match the desired state, controllers attempt to correct it.

Examples:

- Node Controller.
- Deployment Controller.
- ReplicaSet Controller.
- Job Controller.
- EndpointSlice Controller.

Example:

If a Deployment requires 3 replicas but only 2 Pods are running, the relevant controllers work to create another Pod.

### 3.5 cloud-controller-manager

The Cloud Controller Manager integrates Kubernetes with cloud provider APIs.

It may manage:

- Cloud Load Balancers.
- Cloud networking.
- Cloud node information.
- Cloud storage integration.

It is used when cloud-provider integration is required.

## 4. Worker Node Architecture

Worker Nodes are machines where Kubernetes workloads run.

A Worker Node can be a virtual machine or physical server.

Main components:

1. kubelet
2. Container Runtime
3. kube-proxy (where used)

### 4.1 kubelet

Kubelet is an agent running on every Worker Node.

It communicates with the API Server and ensures that assigned Pods are running according to their specifications.

Responsibilities:

- Monitor assigned Pods.
- Communicate with the Container Runtime.
- Report Node and Pod status.
- Perform configured health checks.
- Mount required volumes.

### 4.2 Container Runtime

The Container Runtime is responsible for running containers.

Examples:

- containerd
- CRI-O

The runtime communicates with kubelet through the Container Runtime Interface (CRI).

It performs tasks such as:

- Pulling container images.
- Creating containers.
- Starting containers.
- Stopping containers.
- Removing containers.

### 4.3 kube-proxy

kube-proxy is a network component that runs on Worker Nodes in many Kubernetes networking setups.

Responsibilities:

- Implements Kubernetes Service networking.
- Maintains network rules.
- Helps route traffic to Service backends.

Some networking implementations provide equivalent Service-routing functionality without kube-proxy.

## 5. How Kubernetes Components Communicate

Kubernetes components communicate through the API Server.

Example workflow:

1. Administrator creates a Deployment YAML file.
2. Administrator executes `kubectl apply`.
3. kubectl sends the request to the API Server.
4. API Server authenticates and validates the request.
5. Desired cluster state is stored in etcd.
6. Deployment Controller observes the new Deployment.
7. ReplicaSet Controller ensures the required number of Pods.
8. Scheduler selects suitable Worker Nodes.
9. Kubelet receives the assigned Pod specification.
10. Container Runtime pulls images and starts containers.
11. Node status is reported back to the API Server.

## 6. Kubernetes Request Flow

Example command:

```bash
kubectl apply -f deployment.yaml
```

Request flow:

```text
Administrator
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
Validation and Admission
     |
     v
etcd
     |
     v
Controllers
     |
     v
Scheduler
     |
     v
Worker Node
     |
     v
Kubelet
     |
     v
Container Runtime
     |
     v
Application Pod
```

This is a simplified workflow. Controllers and other components continuously reconcile cluster state and do not necessarily execute as one strictly sequential transaction.

## 7. What Happens When a Pod Is Created?

Suppose we create a Pod with this command:

```bash
kubectl run nginx --image=nginx
```

The following process occurs:

1. kubectl sends the Pod creation request.
2. API Server validates the request.
3. Pod information is persisted in etcd.
4. Scheduler selects a suitable Worker Node.
5. Kubelet on that Node observes the assigned Pod.
6. Container Runtime pulls the Nginx image if required.
7. Container Runtime starts the container.
8. Kubelet reports Pod status to the API Server.

The Pod can then become Ready if its containers and readiness conditions are satisfied.

## 8. High Availability in Kubernetes

High Availability (HA) means designing a cluster to reduce downtime when components fail.

Production Kubernetes clusters commonly use:

- Multiple Control Plane instances.
- Multiple API Server instances.
- Highly available etcd.
- Multiple Worker Nodes.
- Reliable load balancing.
- Backup and disaster recovery plans.
- Monitoring and alerting.

Important:

Multiple Control Plane instances alone do not guarantee complete high availability. etcd, networking, storage, and external dependencies must also be designed appropriately.

## 9. Control Plane vs Worker Node

| Control Plane | Worker Node |
|---|---|
| Manages cluster | Runs application workloads |
| Contains API Server | Contains kubelet |
| Contains etcd | Contains Container Runtime |
| Contains Scheduler | May contain kube-proxy |
| Runs Controllers | Runs application Pods |
| Makes cluster management decisions | Executes assigned workloads |

## 10. Kubernetes Architecture Best Practices

- Use multiple Control Plane instances for production HA.
- Protect etcd with regular backups.
- Restrict API Server access.
- Use Role-Based Access Control (RBAC).
- Enable encryption for sensitive Kubernetes data.
- Monitor Node and Pod health.
- Use resource requests and limits.
- Keep Kubernetes components updated.
- Use network policies where supported.
- Maintain disaster recovery procedures.

## 11. Troubleshooting Kubernetes Components

| Problem | Component to Investigate |
|---|---|
| kubectl cannot connect | API Server / kubeconfig / network |
| Pod remains Pending | Scheduler / resource availability |
| Container fails to start | Kubelet / Container Runtime |
| Cluster state issues | etcd |
| Deployment has fewer replicas | Controllers / Pod events |
| Service connectivity failure | Service configuration / networking |
| Node becomes NotReady | Kubelet / Node health |

Useful commands:

```bash
kubectl get nodes
kubectl get pods -A
kubectl get componentstatuses
kubectl describe node
kubectl get events -A
kubectl cluster-info
```

Note: `kubectl get componentstatuses` is deprecated and unavailable in many modern Kubernetes versions. Prefer checking individual component health through supported health endpoints, metrics, events, and provider-specific diagnostics.

## 12. Kubernetes Architecture Interview Questions

**Q1. What are the two main parts of Kubernetes architecture?**

Control Plane and Worker Nodes.

**Q2. What is the responsibility of the API Server?**

It processes Kubernetes API requests and acts as the main communication point for cluster components.

**Q3. What is etcd?**

etcd is a distributed key-value store that maintains Kubernetes cluster state and configuration.

**Q4. What does the Scheduler do?**

It selects a suitable Worker Node for newly created Pods.

**Q5. What is kubelet?**

Kubelet is an agent running on each Worker Node that ensures assigned Pods are running according to their specifications.

**Q6. What is the role of the Container Runtime?**

It pulls images and manages container execution.

**Q7. What is the role of kube-proxy?**

It implements Service networking on Worker Nodes in Kubernetes environments that use kube-proxy.

**Q8. What happens if etcd becomes unavailable?**

Kubernetes may be unable to persist or retrieve cluster state correctly. Existing workloads may continue running temporarily, but cluster management operations can be affected.

**Q9. What happens if the Scheduler stops working?**

Existing Pods may continue running, but newly created unscheduled Pods may remain Pending.

**Q10. What happens if a Worker Node fails?**

The Control Plane detects the Node failure. Controllers may attempt to replace affected Pods on healthy Nodes, depending on workload configuration and available resources.

## 13. Key Takeaways

- Kubernetes architecture has Control Plane and Worker Nodes.
- API Server is the main communication point.
- etcd stores cluster state.
- Scheduler selects suitable Nodes for Pods.
- Controller Manager maintains desired state.
- Kubelet manages assigned Pods on Worker Nodes.
- Container Runtime executes containers.
- kube-proxy implements Service networking in many setups.
- High Availability requires planning across the entire cluster.
