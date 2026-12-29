# Kubernetes Horizontal Pod Autoscaling (HPA)

## 1. What is Autoscaling?

Autoscaling is the process of automatically increasing or decreasing application resources based on workload demand.

Kubernetes supports different types of autoscaling:

- Horizontal Pod Autoscaler (HPA)
- Vertical Pod Autoscaler (VPA)
- Cluster Autoscaler

## 2. What is Horizontal Pod Autoscaler (HPA)?

HPA automatically increases or decreases the number of Pod replicas based on observed metrics such as CPU or Memory utilization.

For example:

- Low traffic: 2 Pods
- High traffic: 5 Pods
- Traffic decreases: 2 Pods

HPA helps applications handle changing workloads.

## 3. How HPA Works

1. Metrics Server collects resource usage information.
2. HPA reads the metrics.
3. HPA compares current utilization with the target.
4. HPA calculates the required number of replicas.
5. Kubernetes adjusts the Deployment replica count.

## 4. HPA Architecture

```text
             Application Traffic
                     |
                     v
               Kubernetes
                     |
                     v
                Deployment
                     |
             +-------+-------+
             |       |       |
            Pod     Pod     Pod
                     |
                     v
              Metrics Server
                     |
                     v
          Horizontal Pod Autoscaler
                     |
                     v
           Adjust Replica Count
```

## 5. Prerequisites

Before using CPU-based HPA:

- A running Kubernetes cluster.
- A Deployment.
- CPU resource requests configured on containers.
- Metrics Server installed and working.

Check Metrics Server:

```bash
kubectl get deployment metrics-server -n kube-system
```

Check available metrics:

```bash
kubectl top nodes
```

If metrics are unavailable, check the Metrics Server installation and cluster configuration.

## 6. Create a Deployment

Create `nginx-deployment.yaml`:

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
              cpu: "100m"
              memory: "128Mi"
            limits:
              cpu: "500m"
              memory: "256Mi"
```

Apply:

```bash
kubectl apply -f nginx-deployment.yaml
```

## 7. Create an HPA Using kubectl

Create an HPA that targets 50% average CPU utilization:

```bash
kubectl autoscale deployment nginx-deployment \
  --cpu-percent=50 \
  --min=2 \
  --max=10 \
  -n development
```

This configuration means:

- Minimum replicas: 2
- Maximum replicas: 10
- Target CPU utilization: 50% of requested CPU

## 8. Verify HPA

Check HPA:

```bash
kubectl get hpa -n development
```

View detailed information:

```bash
kubectl describe hpa nginx-deployment -n development
```

Check Deployment replicas:

```bash
kubectl get deployment nginx-deployment -n development
```

## 9. Create HPA Using YAML

Create `hpa.yaml`:

```yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: nginx-hpa
  namespace: development
spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: nginx-deployment
  minReplicas: 2
  maxReplicas: 10
  metrics:
    - type: Resource
      resource:
        name: cpu
        target:
          type: Utilization
          averageUtilization: 50
```

Apply:

```bash
kubectl apply -f hpa.yaml
```

Verify:

```bash
kubectl get hpa -n development
```

## 10. Important HPA Commands

Watch HPA changes:

```bash
kubectl get hpa -n development --watch
```

Check Pod replicas:

```bash
kubectl get pods -n development
```

Check resource utilization:

```bash
kubectl top pods -n development
```

Delete HPA:

```bash
kubectl delete hpa nginx-deployment -n development
```

## 11. Important HPA Concepts

### Minimum Replicas

The lowest number of Pods HPA can maintain.

### Maximum Replicas

The highest number of Pods HPA can create.

### Target CPU Utilization

The desired average CPU usage as a percentage of the CPU requests.

### Scaling Behavior

HPA supports scaling policies and stabilization windows to control how quickly replicas increase or decrease.

## 12. HPA vs VPA vs Cluster Autoscaler

| Autoscaler | Purpose |
|---|---|
| HPA | Changes the number of Pods |
| VPA | Adjusts CPU and Memory requests for containers |
| Cluster Autoscaler | Changes the number of cluster Nodes |

## 13. Best Practices

- Configure CPU requests before using CPU utilization-based HPA.
- Install and verify Metrics Server.
- Set appropriate minimum and maximum replicas.
- Monitor scaling behavior.
- Avoid unnecessarily aggressive scaling policies.
- Test autoscaling under realistic workloads.
- Monitor cluster capacity when Pods scale up.

## 14. Common Interview Questions

**Q1. What is HPA in Kubernetes?**

HPA automatically adjusts the number of Pod replicas based on observed metrics.

**Q2. What is the purpose of Metrics Server?**

Metrics Server collects resource usage metrics from Kubernetes Nodes and Pods.

**Q3. What is the difference between HPA and VPA?**

HPA changes the number of Pods, while VPA adjusts resource requests for containers.

**Q4. Why are CPU requests important for HPA?**

CPU utilization targets are calculated relative to CPU requests. Without CPU requests, CPU utilization-based scaling may not work correctly.

**Q5. What is the purpose of minReplicas and maxReplicas?**

They define the minimum and maximum number of replicas HPA can maintain.

**Q6. Does HPA automatically create new Nodes?**

No. HPA scales Pods. Cluster Autoscaler can add Nodes when cluster capacity is insufficient, if configured and supported by the environment.

## 15. Practical Lab

1. Create a Kubernetes Deployment with CPU requests.
2. Verify Metrics Server.
3. Create an HPA with a 50% CPU target.
4. Set minimum replicas to 2 and maximum replicas to 10.
5. Monitor HPA using `kubectl get hpa --watch`.
6. Observe how replicas change under different workloads.

## Conclusion

Horizontal Pod Autoscaler helps Kubernetes applications handle changing traffic by automatically adjusting the number of Pod replicas.

It is an important concept for building scalable and production-ready applications.
