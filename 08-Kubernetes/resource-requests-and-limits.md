# Kubernetes Resource Requests and Limits

## 1. Introduction

Kubernetes manages application resources such as CPU and Memory.

Resource Requests and Limits help control how much CPU and Memory a container can use.

They help maintain application stability and prevent one application from consuming excessive resources.

## 2. What are Resource Requests?

Requests define the minimum amount of CPU and Memory that Kubernetes should consider when scheduling a Pod.

For example:

```yaml
resources:
  requests:
    cpu: "250m"
    memory: "128Mi"
```

This means:
- CPU request: 250 millicores (0.25 CPU core).
- Memory request: 128 MiB.

The Kubernetes Scheduler uses requests to decide which Node has enough available resources.

## 3. What are Resource Limits?

Limits define the maximum CPU and Memory a container is allowed to use.

Example:

```yaml
resources:
  limits:
    cpu: "500m"
    memory: "256Mi"
```

This means:
- Maximum CPU: 0.5 CPU core.
- Maximum Memory: 256 MiB.

CPU usage can be throttled when the limit is reached.

A container that exceeds its memory limit may be terminated with an `OOMKilled` reason.

## 4. CPU Units

Kubernetes measures CPU in cores or millicores.

| CPU Value | Meaning |
|---|---|
| 1 | 1 CPU core |
| 500m | 0.5 CPU core |
| 250m | 0.25 CPU core |
| 100m | 0.1 CPU core |

1000 millicores = 1 CPU core.

## 5. Memory Units

Kubernetes supports memory quantities such as:

| Unit | Meaning |
|---|---|
| Ki | Kibibyte |
| Mi | Mebibyte |
| Gi | Gibibyte |
| K | Kilobyte |
| M | Megabyte |
| G | Gigabyte |

For example:

- 128Mi = 128 mebibytes.
- 512Mi = 512 mebibytes.
- 1Gi = 1 gibibyte.

## 6. Complete Pod YAML Example

Create a file named `resource-pod.yaml`:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: resource-demo
  namespace: development
spec:
  containers:
    - name: nginx
      image: nginx:1.27
      resources:
        requests:
          cpu: "250m"
          memory: "128Mi"
        limits:
          cpu: "500m"
          memory: "256Mi"
```

Apply the configuration:

```bash
kubectl apply -f resource-pod.yaml
```

Check the Pod:

```bash
kubectl get pods -n development
```

View detailed information:

```bash
kubectl describe pod resource-demo -n development
```

## 7. Requests vs Limits

| Feature | Requests | Limits |
|---|---|---|
| Purpose | Scheduling requirement | Maximum resource usage |
| CPU | Used for scheduling | CPU throttling |
| Memory | Used for scheduling | Can cause OOMKilled |
| Required | Not always | Not always |

## 8. What is OOMKilled?

OOMKilled means Out Of Memory Killed.

It happens when a container exceeds its available memory limit and the system terminates it.

Check Pod details:

```bash
kubectl describe pod resource-demo -n development
```

Check container status:

```bash
kubectl get pod resource-demo -n development -o jsonpath='{.status.containerStatuses[*].lastState.terminated.reason}'
```

## 9. What is CPU Throttling?

CPU throttling happens when a container tries to use more CPU than its configured CPU limit.

Kubernetes restricts the container's CPU usage to the configured limit.

Unlike memory limit violations, CPU limit violations generally do not terminate the container.

## 10. Resource Requests and Limits in Deployments

Example Deployment:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-deployment
  namespace: development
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
          image: nginx:1.27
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
kubectl apply -f deployment.yaml
```

Check:

```bash
kubectl get deployments -n development
```

## 11. Useful Commands

Check Node resource information:

```bash
kubectl describe nodes
```

Check Pod details:

```bash
kubectl describe pods -n development
```

Check resource usage, if Metrics Server is installed:

```bash
kubectl top nodes
```

```bash
kubectl top pods -n development
```

View Pod YAML:

```bash
kubectl get pod resource-demo -n development -o yaml
```

## 12. Best Practices

- Always understand application resource requirements.
- Set reasonable CPU and Memory requests.
- Configure limits to prevent uncontrolled resource usage.
- Monitor resource usage regularly.
- Avoid setting memory limits too low.
- Review OOMKilled events and CPU throttling.
- Test resource settings before production deployment.

## 13. Common Interview Questions

**Q1. What is a Resource Request in Kubernetes?**

A request specifies the CPU and Memory amount used by the Scheduler when selecting a Node for a Pod.

**Q2. What is a Resource Limit?**

A limit specifies the maximum CPU or Memory a container can consume.

**Q3. What is the difference between CPU and Memory limit behavior?**

CPU usage is throttled when the limit is reached. Exceeding the memory limit can cause the container to be terminated.

**Q4. What is OOMKilled?**

OOMKilled means a container was terminated because it exceeded its available memory limit.

**Q5. What does 500m CPU mean?**

It means half of one CPU core.

**Q6. Which component uses Resource Requests for scheduling?**

The Kubernetes Scheduler.

## 14. Practical Lab

1. Create a Pod with CPU and Memory requests.
2. Configure CPU and Memory limits.
3. Deploy the Pod.
4. Verify resource configuration using `kubectl describe pod`.
5. Check Node and Pod resource usage using `kubectl top`.
6. Observe resource-related events.

## Conclusion

Resource Requests and Limits are essential for Kubernetes resource management.

They help schedule Pods efficiently, control resource consumption, and improve application stability.
