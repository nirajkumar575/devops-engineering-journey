# Kubernetes Resource Requests and Limits

## 1. Introduction

Kubernetes runs multiple applications and containers across cluster nodes.

Each application consumes resources such as:

- CPU
- Memory
- Storage

Kubernetes provides Requests and Limits to manage CPU and Memory consumption.

These settings help Kubernetes schedule Pods efficiently and prevent applications from consuming excessive resources.

## 2. What are Resource Requests?

A Resource Request specifies the minimum amount of CPU or Memory that a container requests for scheduling.

The Kubernetes Scheduler uses resource requests to determine whether a node has enough allocatable resources to run a Pod.

Example:

```yaml
resources:
  requests:
    cpu: "250m"
    memory: "256Mi"
```

Meaning:

- CPU: 250 millicores (0.25 CPU core).
- Memory: 256 MiB.

Important: A request is used for scheduling and resource accounting. It is not a hard maximum on how much the container can consume.

## 3. What are Resource Limits?

A Resource Limit specifies the maximum CPU or Memory a container is allowed to consume.

Example:

```yaml
resources:
  limits:
    cpu: "500m"
    memory: "512Mi"
```

Meaning:

- CPU: 0.5 CPU core.
- Memory: 512 MiB.

CPU and memory behave differently when limits are reached.

### CPU Limit

CPU is a compressible resource.

When a container tries to consume more CPU than its limit, it is throttled.

The container is generally not restarted simply because it reaches its CPU limit.

### Memory Limit

Memory is a non-compressible resource.

If a container exceeds its memory limit, it may be terminated by the system, commonly with an `OOMKilled` reason.

## 4. Difference Between Requests and Limits

| Feature | Requests | Limits |
|---|---|---|
| Purpose | Scheduling and resource reservation | Maximum resource usage |
| CPU | Minimum requested CPU for scheduling | CPU usage is throttled at the limit |
| Memory | Minimum requested memory for scheduling | Exceeding the limit can cause OOM termination |
| Required | Optional unless enforced by policy | Optional unless enforced by policy |

## 5. CPU Units in Kubernetes

Kubernetes measures CPU in cores and millicores.

Examples:

| CPU Value | Meaning |
|---|---|
| 1 | 1 CPU core |
| 500m | 0.5 CPU core |
| 250m | 0.25 CPU core |
| 100m | 0.1 CPU core |
| 2000m | 2 CPU cores |

The letter `m` represents millicores.

For example:

```yaml
resources:
  requests:
    cpu: "500m"
  limits:
    cpu: "1000m"
```

This requests half a CPU core and allows usage up to one CPU core.

## 6. Memory Units in Kubernetes

Kubernetes supports binary and decimal memory units.

Common binary units:

- Ki = Kibibyte
- Mi = Mebibyte
- Gi = Gibibyte
- Ti = Tebibyte

Examples:

| Memory Value | Meaning |
|---|---|
| 128Mi | 128 Mebibytes |
| 256Mi | 256 Mebibytes |
| 512Mi | 512 Mebibytes |
| 1Gi | 1 Gibibyte |
| 2Gi | 2 Gibibytes |

Example:

```yaml
resources:
  requests:
    memory: "256Mi"
  limits:
    memory: "512Mi"
```

## 7. Complete Pod Example

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: resource-demo
spec:
  containers:
    - name: nginx
      image: nginx
      resources:
        requests:
          cpu: "250m"
          memory: "128Mi"
        limits:
          cpu: "500m"
          memory: "256Mi"
```

Apply:

```bash
kubectl apply -f resource-demo.yaml
```

Verify:

```bash
kubectl get pods
```

Describe:

```bash
kubectl describe pod resource-demo
```

## 8. Resource Requests and Limits in Deployments

In production environments, resource settings are commonly defined in Deployment manifests.

Example:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web-app
spec:
  replicas: 2
  selector:
    matchLabels:
      app: web-app
  template:
    metadata:
      labels:
        app: web-app
    spec:
      containers:
        - name: nginx
          image: nginx
          resources:
            requests:
              cpu: "250m"
              memory: "128Mi"
            limits:
              cpu: "500m"
              memory: "256Mi"
```

Each replica has its own container resource requests and limits.

For two replicas, the total CPU request is 500m and the total memory request is 256Mi, excluding additional Pod overhead.

## 9. Kubernetes QoS Classes

Kubernetes assigns a Quality of Service (QoS) class to each Pod based on the resource requests and limits of its containers.

There are three main QoS classes.

### A. Guaranteed

A Pod receives Guaranteed QoS when every container has CPU and Memory requests and limits configured, and each request equals its corresponding limit.

Example:

```yaml
resources:
  requests:
    cpu: "500m"
    memory: "512Mi"
  limits:
    cpu: "500m"
    memory: "512Mi"
```

### B. Burstable

A Pod receives Burstable QoS when it does not qualify for Guaranteed but at least one container has a CPU or Memory request or limit configured.

Example:

```yaml
resources:
  requests:
    cpu: "250m"
    memory: "256Mi"
  limits:
    cpu: "500m"
    memory: "512Mi"
```

### C. BestEffort

A Pod receives BestEffort QoS when none of its containers has CPU or Memory requests or limits configured.

Example:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: besteffort-pod
spec:
  containers:
    - name: nginx
      image: nginx
```

## 10. QoS Class Comparison

| QoS Class | Resource Configuration | Eviction Priority |
|---|---|---|
| Guaranteed | CPU and Memory requests equal limits for every container | Generally lowest eviction priority |
| Burstable | Some CPU or Memory requests or limits configured | Intermediate |
| BestEffort | No CPU or Memory requests or limits | Generally highest eviction priority |

Kubernetes considers QoS class, node resource pressure, and actual resource usage when deciding which Pods to evict.

## 11. What is ResourceQuota?

A ResourceQuota limits aggregate resource consumption within a namespace.

It helps administrators prevent one namespace from consuming excessive cluster resources.

Example:

```yaml
apiVersion: v1
kind: ResourceQuota
metadata:
  name: compute-quota
  namespace: development
spec:
  hard:
    requests.cpu: "4"
    requests.memory: "8Gi"
    limits.cpu: "8"
    limits.memory: "16Gi"
    pods: "20"
```

Apply:

```bash
kubectl apply -f resource-quota.yaml
```

Check:

```bash
kubectl get resourcequota -n development
```

Describe:

```bash
kubectl describe resourcequota compute-quota -n development
```

A ResourceQuota can enforce aggregate limits on resources such as CPU, memory, and the number of Pods.

## 12. What is LimitRange?

A LimitRange defines default, minimum, and maximum resource constraints for individual containers or Pods within a namespace.

It can automatically apply default resource requests and limits when they are not specified.

Example:

```yaml
apiVersion: v1
kind: LimitRange
metadata:
  name: container-limits
