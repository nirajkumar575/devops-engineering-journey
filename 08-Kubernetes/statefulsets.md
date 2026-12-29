# Kubernetes StatefulSets

## 1. What is a StatefulSet?

A StatefulSet is a Kubernetes workload resource used to manage stateful applications.

It provides:
- Stable and unique Pod names.
- Stable network identities.
- Persistent storage for each Pod.
- Ordered deployment and scaling.
- Ordered termination and updates.

StatefulSets are commonly used for applications that require stable identity and persistent data.

Examples:
- MySQL
- PostgreSQL
- MongoDB
- Apache Kafka
- Elasticsearch

## 2. StatefulSet vs Deployment

| Feature | Deployment | StatefulSet |
|---|---|---|
| Pod Identity | Interchangeable | Stable |
| Pod Names | Random suffix | Ordered names |
| Storage | Usually shared or temporary | Dedicated persistent storage |
| Scaling | General-purpose | Ordered |
| Use Case | Stateless apps | Stateful apps |

Example Pod names:

Deployment:
```text
nginx-7d8f9c6b5-x1abc
nginx-7d8f9c6b5-y2def
```

StatefulSet:
```text
mysql-0
mysql-1
mysql-2
```

## 3. Stable Network Identity

StatefulSet Pods receive predictable names and DNS identities.

For example:
```text
mysql-0.mysql-service.default.svc.cluster.local
mysql-1.mysql-service.default.svc.cluster.local
```

This helps distributed applications identify individual instances.

## 4. StatefulSet YAML Example

```yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: nginx-statefulset
spec:
  serviceName: nginx-headless
  replicas: 3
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
          image: nginx:latest
          ports:
            - containerPort: 80
              name: web
```

## 5. Headless Service

StatefulSets commonly use a Headless Service to provide stable network identities.

```yaml
apiVersion: v1
kind: Service
metadata:
  name: nginx-headless
spec:
  clusterIP: None
  selector:
    app: nginx
  ports:
    - port: 80
      name: web
```

## 6. Persistent Storage with volumeClaimTemplates

Each StatefulSet Pod can receive its own PersistentVolumeClaim.

```yaml
volumeClaimTemplates:
  - metadata:
      name: data
    spec:
      accessModes:
        - ReadWriteOnce
      resources:
        requests:
          storage: 1Gi
```

This configuration belongs under the StatefulSet's `spec`, alongside `serviceName`, `replicas`, `selector`, and `template`.

## 7. Important Kubernetes Commands

Check StatefulSets:
```bash
kubectl get statefulsets
```

Short form:
```bash
kubectl get sts
```

Describe a StatefulSet:
```bash
kubectl describe statefulset nginx-statefulset
```

View StatefulSet Pods:
```bash
kubectl get pods
```

Scale a StatefulSet:
```bash
kubectl scale statefulset nginx-statefulset --replicas=3
```

Delete a StatefulSet:
```bash
kubectl delete statefulset nginx-statefulset
```

## 8. Important Characteristics

- StatefulSet Pod names remain stable across rescheduling.
- Each Pod can have its own persistent storage.
- Pods are created and terminated in an ordered manner by default.
- A Headless Service is commonly used for stable DNS identities.
- Deleting a StatefulSet does not automatically delete its associated PersistentVolumeClaims.

## 9. StatefulSet Use Cases

| Application | Why StatefulSet? |
|---|---|
| MySQL | Persistent database storage |
| PostgreSQL | Stable database identity |
| MongoDB | Stateful database instances |
| Kafka | Stable broker identities |
| Elasticsearch | Persistent cluster nodes |

## 10. Best Practices

1. Use PersistentVolumeClaims for important data.
2. Configure resource requests and limits.
3. Configure readiness and liveness probes.
4. Use Headless Services when stable Pod DNS is required.
5. Plan database backups and recovery.
6. Avoid using StatefulSets when a Deployment is sufficient.
7. Test storage recovery before production deployment.

## 11. Interview Questions

**Q1. What is a StatefulSet in Kubernetes?**

A StatefulSet manages stateful applications that require stable network identities, persistent storage, and ordered deployment.

**Q2. What is the difference between Deployment and StatefulSet?**

Deployment manages interchangeable Pods, while StatefulSet provides stable identities and storage for stateful workloads.

**Q3. What is a Headless Service?**

A Headless Service is a Kubernetes Service configured with `clusterIP: None`. It provides DNS records for individual Pods instead of a single cluster IP.

**Q4. Does StatefulSet provide persistent storage?**

It can provide dedicated persistent storage through `volumeClaimTemplates`.

**Q5. What happens when a StatefulSet Pod is deleted?**

Kubernetes can recreate the Pod with the same ordinal name and, when configured, reattach its associated persistent storage.

## 12. Practical Lab (For Future Practice)

1. Create a Headless Service.
2. Create a StatefulSet with three replicas.
3. Verify Pod names.
4. Delete one Pod and observe its recreation.
5. Check PersistentVolumeClaims.
6. Scale the StatefulSet.
7. Verify stable Pod identities.

---

## Conclusion

Kubernetes StatefulSets are useful for managing stateful applications such as databases and distributed systems that require stable identities and persistent storage.
