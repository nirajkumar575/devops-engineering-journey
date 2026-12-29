# Kubernetes Troubleshooting Guide

## 1. Introduction

Kubernetes troubleshooting is the process of identifying and resolving problems in Kubernetes clusters, Nodes, Pods, Deployments, and Services.

A DevOps Engineer should know how to investigate failures using commands, logs, events, and resource information.

## 2. Common Kubernetes Pod Statuses

| Status | Meaning |
|---|---|
| Pending | Pod is waiting to be scheduled or initialized |
| Running | At least one container is running |
| Succeeded | All containers completed successfully |
| Failed | All containers have terminated, and at least one failed |
| Unknown | Kubernetes cannot determine the Pod state |

## 3. Check Cluster Health

Check cluster Nodes:

```bash
kubectl get nodes
```

Check all Pods:

```bash
kubectl get pods -A
```

Check cluster information:

```bash
kubectl cluster-info
```

Check namespace resources:

```bash
kubectl get all -n development
```

## 4. Troubleshooting Pod Pending

### Problem

A Pod remains in Pending status.

### Possible Causes

- Insufficient CPU or Memory.
- Node is unavailable.
- Node selector does not match any Node.
- PersistentVolumeClaim is not bound.
- Scheduling constraints cannot be satisfied.

### Troubleshooting Commands

```bash
kubectl get pods -n development
```

```bash
kubectl describe pod <pod-name> -n development
```

Check Nodes:

```bash
kubectl get nodes
```

Check Events:

```bash
kubectl get events -n development --sort-by=.metadata.creationTimestamp
```

### Possible Solution

Review resource requests, Node labels, scheduling constraints, and storage configuration.

## 5. Troubleshooting CrashLoopBackOff

### Problem

A container repeatedly starts and crashes.

### Possible Causes

- Application startup error.
- Incorrect environment variables.
- Missing configuration.
- Incorrect application command.
- Failed dependency connection.
- Liveness probe failures.

### Troubleshooting Commands

Check Pods:

```bash
kubectl get pods -n development
```

Check container logs:

```bash
kubectl logs <pod-name> -n development
```

Check previous container logs:

```bash
kubectl logs <pod-name> -n development --previous
```

Describe the Pod:

```bash
kubectl describe pod <pod-name> -n development
```

### Possible Solution

Check application logs, startup configuration, dependencies, and health probes.

## 6. Troubleshooting ImagePullBackOff

### Problem

Kubernetes cannot download the container image.

### Possible Causes

- Incorrect image name.
- Invalid image tag.
- Private registry authentication failure.
- Network connectivity issue.
- Registry unavailable.

### Troubleshooting Commands

```bash
kubectl describe pod <pod-name> -n development
```

Check the image:

```bash
kubectl get pod <pod-name> -n development -o jsonpath='{.spec.containers[*].image}'
```

### Possible Solution

Verify the image name and tag, registry connectivity, and image pull credentials.

For a private registry, configure an appropriate imagePullSecret.

## 7. Troubleshooting OOMKilled

### Problem

A container is terminated because it exceeds its available memory limit.

### Possible Causes

- Memory limit is too low.
- Application memory leak.
- Excessive workload.
- Unexpected memory consumption.

### Troubleshooting Commands

```bash
kubectl describe pod <pod-name> -n development
```

Check resource usage if Metrics Server is installed:

```bash
kubectl top pods -n development
```

### Possible Solution

Analyze application memory usage and adjust resource requests and limits based on actual requirements.

## 8. Troubleshooting FailedScheduling

### Problem

The Scheduler cannot place a Pod on an available Node.

### Possible Causes

- Insufficient CPU or Memory.
- Node taints.
- Node selector mismatch.
- Affinity rules cannot be satisfied.
- Storage constraints.

### Troubleshooting Commands

```bash
kubectl describe pod <pod-name> -n development
```

Check Nodes:

```bash
kubectl get nodes
```

Check Node details:

```bash
kubectl describe nodes
```

### Possible Solution

Review scheduling events, resource availability, taints, tolerations, labels, and affinity rules.

## 9. Troubleshooting Service Connectivity

### Problem

An application cannot communicate with another Service.

### Possible Causes

- Incorrect Service name.
- Incorrect Service port.
- Missing Pod labels.
- Incorrect Service selector.
- Application is not listening on the expected port.
- NetworkPolicy restrictions.

### Troubleshooting Commands

Check Services:

```bash
kubectl get services -n development
```

Check Service details:

```bash
kubectl describe service <service-name> -n development
```

Check EndpointSlices:

```bash
kubectl get endpointslices -n development
```

Check Pods and labels:

```bash
kubectl get pods --show-labels -n development
```

### Possible Solution

Verify Service selectors, Pod labels, target ports, application listening ports, and NetworkPolicies.

## 10. Troubleshooting Deployment

Check Deployment:

```bash
kubectl get deployments -n development
```

Describe Deployment:

```bash
kubectl describe deployment <deployment-name> -n development
```

Check rollout status:

```bash
kubectl rollout status deployment/<deployment-name> -n development
```

Check rollout history:

```bash
kubectl rollout history deployment/<deployment-name> -n development
```

Restart a Deployment:

```bash
kubectl rollout restart deployment/<deployment-name> -n development
```

Rollback to the previous revision:

```bash
kubectl rollout undo deployment/<deployment-name> -n development
```

## 11. Important Troubleshooting Commands

| Command | Purpose |
|---|---|
| `kubectl get pods` | List Pods |
| `kubectl describe pod` | Inspect Pod details and events |
| `kubectl logs` | View container logs |
| `kubectl logs --previous` | View previous container logs |
| `kubectl get events` | Inspect cluster events |
| `kubectl get nodes` | List Nodes |
| `kubectl top pods` | View Pod resource usage |
| `kubectl top nodes` | View Node resource usage |
| `kubectl get services` | List Services |
| `kubectl get deployments` | List Deployments |

## 12. A Practical Troubleshooting Workflow

Follow this sequence when investigating a Kubernetes issue:

1. Identify the affected application or resource.
2. Check its current status using `kubectl get`.
3. Inspect detailed information using `kubectl describe`.
4. Review container logs using `kubectl logs`.
5. Check recent events using `kubectl get events`.
6. Investigate resource usage and configuration.
7. Identify the root cause.
8. Apply a controlled fix.
9. Verify that the application is healthy.
10. Document the issue and its resolution.

## 13. Best Practices

- Check logs before restarting applications.
- Understand the root cause instead of repeatedly deleting Pods.
- Monitor CPU and Memory usage.
- Configure readiness, liveness, and startup probes correctly.
- Maintain proper resource requests and limits.
- Monitor cluster events.
- Keep application configurations and Secrets organized.
- Document recurring incidents and resolutions.
- Verify application health after every fix.

## 14. Common Interview Questions

**Q1. What is CrashLoopBackOff?**

It indicates that a container repeatedly starts and crashes, with Kubernetes applying increasing delays between restart attempts.

**Q2. What is ImagePullBackOff?**

It indicates that Kubernetes cannot pull the required container image and is retrying with backoff.

**Q3. What is OOMKilled?**

It means a container was terminated after exceeding its available memory limit.

**Q4. How do you check Pod logs?**

Use `kubectl logs <pod-name>`.

**Q5. How do you troubleshoot a Pending Pod?**

Use `kubectl describe pod` and inspect scheduling events, resource availability, and storage requirements.

**Q6. How do you rollback a Deployment?**

Use `kubectl rollout undo deployment/<deployment-name>`.

**Q7. How do you check Kubernetes events?**

Use `kubectl get events -A`.

## 15. Practical Lab

1. Deploy an application in the development namespace.
2. Inspect its status using `kubectl get pods`.
3. Describe the Pod and review its events.
4. Inspect application logs.
5. Investigate a deliberately incorrect image name in a test Deployment.
6. Correct the image and verify recovery.
7. Check Deployment rollout status.
8. Practice rolling back a Deployment.

## Conclusion

Kubernetes troubleshooting is an essential DevOps skill.

Understanding Pod statuses, logs, events, resource usage, and Deployment rollouts helps engineers identify and resolve production issues efficiently.
