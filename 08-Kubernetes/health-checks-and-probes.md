# Kubernetes Health Checks and Probes

## 1. What are Kubernetes Health Checks?

Kubernetes Health Checks are mechanisms used to monitor the health and availability of containers running inside Pods.

They help Kubernetes determine whether an application has started, is ready to receive traffic, or needs to be restarted.

## 2. Types of Kubernetes Probes

Kubernetes provides three main types of probes:

### 1. Liveness Probe

A Liveness Probe checks whether an application is still running correctly.

If the probe repeatedly fails, Kubernetes restarts the affected container.

### 2. Readiness Probe

A Readiness Probe checks whether an application is ready to receive traffic.

If the probe fails, Kubernetes removes the Pod from the ready endpoints of its associated Services.

The container is not automatically restarted because of a readiness failure.

### 3. Startup Probe

A Startup Probe checks whether an application has successfully started.

It is useful for applications that need more time to initialize.

Until the startup probe succeeds, Kubernetes does not run the configured liveness and readiness probes for that container.

## 3. Probe Types

Probes can use different checking methods:

- HTTP GET: Sends an HTTP request to an application endpoint.
- TCP Socket: Checks whether a TCP port can be connected to.
- Exec: Runs a command inside the container.
- gRPC: Checks application health using a gRPC health endpoint.

## 4. Kubernetes Probe YAML Example

Create a file named `health-check.yaml`.

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: nginx-health-demo
spec:
  containers:
    - name: nginx
      image: nginx:latest
      ports:
        - containerPort: 80

      startupProbe:
        httpGet:
          path: /
          port: 80
        failureThreshold: 30
        periodSeconds: 10

      livenessProbe:
        httpGet:
          path: /
          port: 80
        initialDelaySeconds: 10
        periodSeconds: 10

      readinessProbe:
        httpGet:
          path: /
          port: 80
        initialDelaySeconds: 5
        periodSeconds: 5
```

## 5. Important Probe Configuration Parameters

| Parameter | Purpose |
|---|---|
| initialDelaySeconds | Delay before starting a probe |
| periodSeconds | Time between probe checks |
| timeoutSeconds | Maximum time allowed for a probe |
| failureThreshold | Consecutive failures before action |
| successThreshold | Consecutive successes required |

## 6. Important Kubernetes Commands

```bash
# Create a Pod with health checks
kubectl apply -f health-check.yaml

# List Pods
kubectl get pods

# Watch Pod status
kubectl get pods -w

# Describe Pod health information
kubectl describe pod nginx-health-demo

# Check Pod events
kubectl get events --sort-by=.metadata.creationTimestamp

# View container logs
kubectl logs nginx-health-demo

# Delete Pod
kubectl delete pod nginx-health-demo
```

## 7. Liveness vs Readiness vs Startup Probe

| Feature | Liveness | Readiness | Startup |
|---|---|---|---|
| Purpose | Checks whether container is healthy | Checks whether application can receive traffic | Checks whether application has started |
| Failure action | Restarts container after threshold | Removes Pod from ready endpoints | Restarts container after threshold |
| Main use | Detect stuck applications | Control traffic routing | Support slow-starting applications |

## 8. Why Are Health Checks Important in DevOps?

- Improve application reliability.
- Detect unhealthy containers.
- Support automatic recovery.
- Prevent traffic from reaching unready applications.
- Help manage production workloads.
- Improve deployment quality.

## 9. Best Practices

- Configure suitable probe endpoints.
- Avoid excessively frequent checks.
- Set realistic timeout values.
- Use startup probes for slow-starting applications.
- Do not use liveness probes for dependency checks that may cause unnecessary restarts.
- Monitor probe failures and application logs.

## 10. Kubernetes Health Check Interview Questions

**Q1. What is a Liveness Probe?**

It checks whether an application is running correctly and triggers a container restart after repeated failures.

**Q2. What is a Readiness Probe?**

It checks whether an application is ready to receive traffic.

**Q3. What is a Startup Probe?**

It checks whether an application has completed its startup process.

**Q4. What happens when a Readiness Probe fails?**

The Pod is marked not ready and is removed from the ready endpoints of its associated Services.

**Q5. What happens when a Liveness Probe fails repeatedly?**

Kubernetes restarts the affected container.

**Q6. Why do we use Startup Probes?**

They allow slow-starting applications enough time to initialize before liveness and readiness checks take effect.

## 11. Practical Lab

Practical implementation will be covered later:

- Create a Pod with a Liveness Probe.
- Configure a Readiness Probe.
- Configure a Startup Probe.
- Observe Pod status changes.
- Inspect probe failure events.
- Test automatic container restart.
