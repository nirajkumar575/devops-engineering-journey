# Kubernetes Probes and Health Checks

## 1. Introduction

Kubernetes uses health checks to monitor application containers and determine whether they are starting, running, and ready to receive traffic.

Health checks help Kubernetes detect application failures and manage workloads automatically.

Kubernetes provides three main types of probes:

1. Startup Probe
2. Liveness Probe
3. Readiness Probe

## 2. What is a Kubernetes Probe?

A Probe is a health-check mechanism used by the Kubernetes Kubelet to monitor containers.

Kubernetes can use probes to:

- Detect application startup problems.
- Restart unhealthy containers.
- Prevent traffic from reaching unready applications.
- Improve application availability.
- Manage slow-starting applications.

## 3. Startup Probe

A Startup Probe determines whether an application inside a container has successfully started.

It is useful for applications that take a long time to initialize.

Until the Startup Probe succeeds, Kubernetes does not run the configured Liveness and Readiness probes for that container.

### Example

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: startup-probe-pod
spec:
  containers:
    - name: app
      image: nginx
      startupProbe:
        httpGet:
          path: /
          port: 80
        initialDelaySeconds: 5
        periodSeconds: 5
        failureThreshold: 30
```

In this example:

- Kubernetes checks the application through HTTP.
- The check runs every 5 seconds.
- The container can fail up to 30 consecutive startup checks before Kubernetes treats startup as failed and restarts the container.

## 4. Liveness Probe

A Liveness Probe checks whether an application is still healthy and functioning.

If the configured Liveness Probe fails enough consecutive times, Kubernetes restarts the container.

### Example

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: liveness-probe-pod
spec:
  containers:
    - name: app
      image: nginx
      livenessProbe:
        httpGet:
          path: /
          port: 80
        initialDelaySeconds: 10
        periodSeconds: 10
        timeoutSeconds: 2
        failureThreshold: 3
```

Explanation:

- Kubernetes checks the HTTP endpoint.
- The first check starts after 10 seconds.
- Checks repeat every 10 seconds.
- Each check has a 2-second timeout.
- Three consecutive failures trigger a container restart.

## 5. Readiness Probe

A Readiness Probe checks whether an application is ready to receive traffic.

If the Readiness Probe fails:

- The container continues running.
- The Pod is marked not ready.
- The Pod is removed from the ready endpoints of Services that select it.

When the probe succeeds again, the Pod can receive traffic.

### Example

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: readiness-probe-pod
  labels:
    app: web
spec:
  containers:
    - name: app
      image: nginx
      readinessProbe:
        httpGet:
          path: /
          port: 80
        initialDelaySeconds: 5
        periodSeconds: 5
        timeoutSeconds: 2
        failureThreshold: 3
```

This helps Kubernetes avoid sending normal Service traffic to an application that is not ready.

## 6. Types of Probe Mechanisms

Kubernetes supports several probe mechanisms.

### A. HTTP GET

Kubernetes sends an HTTP request to an application endpoint.

Example:

```yaml
livenessProbe:
  httpGet:
    path: /health
    port: 8080
```

The endpoint should return a successful HTTP status code for the check to pass.

### B. TCP Socket

Kubernetes attempts to establish a TCP connection to a specified port.

Example:

```yaml
readinessProbe:
  tcpSocket:
    port: 8080
  initialDelaySeconds: 5
  periodSeconds: 10
```

This is useful for applications that expose a TCP service.

### C. Exec Command

Kubernetes executes a command inside the container.

The probe succeeds when the command exits with status code 0.

Example:

```yaml
livenessProbe:
  exec:
    command:
      - cat
      - /tmp/healthy
  initialDelaySeconds: 5
  periodSeconds: 10
```

This checks whether the specified file exists and can be read successfully.

## 7. Difference Between Startup, Liveness, and Readiness

| Feature | Startup Probe | Liveness Probe | Readiness Probe |
|---|---|---|---|
| Purpose | Checks successful startup | Checks application health | Checks traffic readiness |
| Failure action | Container restart after threshold | Container restart after threshold | Pod becomes not ready |
| Traffic impact | No direct traffic control | No direct traffic control | Removes Pod from ready Service endpoints |
| Best use | Slow startup applications | Detecting stuck applications | Application readiness |

## 8. Probe Configuration Parameters

Important parameters:

| Parameter | Description |
|---|---|
| initialDelaySeconds | Time to wait before the first probe |
| periodSeconds | Interval between probes |
| timeoutSeconds | Maximum time allowed for one probe |
| successThreshold | Consecutive successes needed to pass |
| failureThreshold | Consecutive failures needed to fail |
| terminationGracePeriodSeconds | Grace period before forced container termination after a liveness or startup failure |

Important:

- `successThreshold` must be 1 for Startup and Liveness probes.
- `failureThreshold` controls how many consecutive failures are required before the probe is considered failed.
- Probe settings should be selected according to the application's startup and response behavior.

## 9. Combined Probe Example

Production applications may require all three probes.

Example:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: application-pod
  labels:
    app: application
spec:
  containers:
    - name: app
      image: nginx
      ports:
        - containerPort: 80

      startupProbe:
        httpGet:
          path: /
          port: 80
        periodSeconds: 5
        failureThreshold: 30

      livenessProbe:
        httpGet:
          path: /
          port: 80
        periodSeconds: 10
        failureThreshold: 3

      readinessProbe:
        httpGet:
          path: /
          port: 80
        periodSeconds: 5
        failureThreshold: 3
```

The Startup Probe protects the application during initialization.

After startup succeeds, Liveness and Readiness checks become active.

## 10. Monitoring Pod Health

Check Pod status:

```bash
kubectl get pods
```

Check detailed Pod information:

```bash
kubectl describe pod <pod-name>
```

Check container logs:

```bash
kubectl logs <pod-name>
```

Check previous container logs:

```bash
kubectl logs <pod-name> --previous
```

Watch Pod status:

```bash
kubectl get pods -w
```

Check Service endpoints:

```bash
kubectl get endpointslices
```

## 11. Common Probe Problems

### A. CrashLoopBackOff

Possible reasons:

- Liveness Probe repeatedly fails.
- Application crashes.
- Incorrect startup configuration.
- Missing dependencies or environment variables.

Troubleshooting:

```bash
kubectl describe pod <pod-name>
```

```bash
kubectl logs <pod-name> --previous
```

### B. Pod Not Ready

Possible reasons:

- Readiness Probe fails.
- Application is still initializing.
- Incorrect health endpoint.
- Required application dependency is unavailable.

Troubleshooting:

```bash
kubectl describe pod <pod-name>
```

### C. Liveness Probe Failed

Possible reasons:

- Incorrect HTTP path.
- Wrong container port.
- Application is stuck.
- Timeout is too short.
- Application is overloaded.

Troubleshooting:

```bash
kubectl get events --sort-by=.metadata.creationTimestamp
```

### D. Startup Probe Failed

Possible reasons:

- Application takes longer than the configured startup allowance.
- Incorrect health endpoint.
- Application fails during initialization.

Review the startup duration and probe thresholds before changing settings.

## 12. Health Check Best Practices

1. Use Startup Probes for slow-starting applications.
2. Use Liveness Probes to detect applications that cannot recover on their own.
3. Use Readiness Probes to control traffic routing.
4. Avoid very aggressive probe intervals.
5. Configure appropriate timeouts and failure thresholds.
6. Use dedicated health-check endpoints when possible.
7. Do not use Liveness Probes merely to check external dependencies such as databases.
8. Ensure health endpoints return accurate application status.
9. Monitor probe failures through events and monitoring tools.
10. Test probe behavior before production deployment.

## 13. DevOps Real-World Scenario

Suppose a company deploys a .NET web application to Kubernetes.

The application requires time to initialize and connect to its services
