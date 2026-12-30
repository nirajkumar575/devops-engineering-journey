# Kubernetes Storage and Persistent Volumes

## 1. Introduction

Containers are designed to be replaceable and may be restarted or recreated at any time.

Data stored inside a container's writable filesystem can be lost when the container is removed.

Kubernetes provides storage resources to manage application data independently of container lifecycles.

Important Kubernetes storage concepts:

- Volumes
- PersistentVolumes (PV)
- PersistentVolumeClaims (PVC)
- StorageClass
- Dynamic Volume Provisioning

## 2. What is a Kubernetes Volume?

A Volume is a storage resource that can be mounted inside a container.

Unlike a container's writable filesystem, a Volume can provide storage that survives container restarts, depending on the volume type.

Example:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: volume-pod
spec:
  containers:
    - name: app
      image: nginx
      volumeMounts:
        - name: app-storage
          mountPath: /usr/share/nginx/html
  volumes:
    - name: app-storage
      emptyDir: {}
```

In this example:

- `emptyDir` creates temporary storage for the Pod.
- The storage is available to the containers in that Pod.
- Data survives a container restart while the Pod remains on the node.
- Data is deleted when the Pod is removed.

## 3. What is a PersistentVolume (PV)?

A PersistentVolume is a cluster-level storage resource provisioned by an administrator or dynamically through a StorageClass.

It represents storage available to Kubernetes workloads.

Examples:

- Cloud disks
- Network file storage
- Storage provided by an external storage system

A PersistentVolume has an independent lifecycle from an individual Pod.

## 4. What is a PersistentVolumeClaim (PVC)?

A PersistentVolumeClaim is a request for storage made by an application or user.

A PVC can specify:

- Requested storage capacity
- Access modes
- StorageClass
- Volume mode

Kubernetes uses a PVC to bind an appropriate PersistentVolume.

**Simple relationship:**

- PV = Available storage resource
- PVC = Request for storage
- Pod = Uses the PVC

## 5. PV and PVC Architecture

Typical storage workflow:

1. An administrator provisions a PersistentVolume, or a StorageClass dynamically provisions storage.
2. An application creates a PersistentVolumeClaim.
3. Kubernetes finds a compatible PersistentVolume.
4. The PVC binds to the PV.
5. A Pod references the PVC.
6. Kubernetes mounts the storage into the container.

## 6. Creating a PersistentVolume

Example YAML for a local development cluster:

```yaml
apiVersion: v1
kind: PersistentVolume
metadata:
  name: local-pv
spec:
  capacity:
    storage: 1Gi
  accessModes:
    - ReadWriteOnce
  persistentVolumeReclaimPolicy: Retain
  storageClassName: manual
  hostPath:
    path: /mnt/data
    type: DirectoryOrCreate
```

Apply:

```bash
kubectl apply -f pv.yaml
```

Verify:

```bash
kubectl get pv
```

Important: `hostPath` is mainly suitable for local testing and single-node development scenarios. It is not a recommended general-purpose production storage solution for multi-node clusters.

## 7. Creating a PersistentVolumeClaim

Example YAML:

```yaml
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: app-pvc
spec:
  accessModes:
    - ReadWriteOnce
  storageClassName: manual
  resources:
    requests:
      storage: 500Mi
```

Apply:

```bash
kubectl apply -f pvc.yaml
```

Verify:

```bash
kubectl get pvc
```

Describe:

```bash
kubectl describe pvc app-pvc
```

Kubernetes binds the PVC to a compatible PV when one is available.

## 8. Using PVC in a Pod

Example:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: storage-pod
spec:
  containers:
    - name: app
      image: nginx
      volumeMounts:
        - name: app-data
          mountPath: /usr/share/nginx/html
  volumes:
    - name: app-data
      persistentVolumeClaim:
        claimName: app-pvc
```

The application can now use the mounted persistent storage.

## 9. What is a StorageClass?

A StorageClass provides a way to define different types of storage offered by a Kubernetes cluster.

It enables dynamic provisioning of PersistentVolumes.

Examples:

- Standard cloud disk
- Premium SSD
- Network file storage
- High-performance storage

A StorageClass can define:

- Provisioner
- Storage parameters
- Reclaim policy
- Volume binding mode
- Expansion settings

Check available StorageClasses:

```bash
kubectl get storageclass
```

Describe a StorageClass:

```bash
kubectl describe storageclass <storage-class-name>
```

## 10. Dynamic Volume Provisioning

Dynamic provisioning allows Kubernetes to create storage automatically when a PVC requests it.

Workflow:

1. A StorageClass is configured.
2. An application creates a PVC referencing that StorageClass.
3. Kubernetes requests storage from the configured provisioner.
4. The provisioner creates the storage.
5. A PersistentVolume is created and bound to the PVC.
6. A Pod mounts the PVC.

Example PVC:

```yaml
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: dynamic-pvc
spec:
  accessModes:
    - ReadWriteOnce
  storageClassName: standard
  resources:
    requests:
      storage: 5Gi
```

The StorageClass named `standard` must exist and have a working provisioner.

## 11. Kubernetes Access Modes

Access modes describe how storage can be mounted by nodes and workloads.

| Access Mode | Meaning |
|---|---|
| ReadWriteOnce (RWO) | Read-write mounting by a single node |
| ReadOnlyMany (ROX) | Read-only mounting by multiple nodes |
| ReadWriteMany (RWX) | Read-write mounting by multiple nodes |
| ReadWriteOncePod (RWOP) | Read-write mounting by a single Pod |

Important:

- Access-mode support depends on the storage driver.
- RWO does not necessarily mean only one Pod can use the volume.
- Multiple Pods on the same node may be able to use an RWO volume.
- RWOP provides a stronger single-Pod mounting restriction when supported.

## 12. PersistentVolume Reclaim Policies

The reclaim policy determines what happens to a PersistentVolume after its PVC is deleted.

Common policies:

### Retain

- Keeps the underlying storage after the PVC is deleted.
- Requires manual cleanup or recovery.
- Useful when data preservation is important.

### Delete

- Deletes the associated storage asset when supported by the provisioner.
- Commonly used with dynamically provisioned storage.

### Recycle

- Legacy policy.
- Deprecated and should not be used for new deployments.

Example:

```yaml
persistentVolumeReclaimPolicy: Retain
```

Always verify the storage provider's behavior before deleting production PVCs or PVs.

## 13. StatefulSet and Persistent Storage

StatefulSets are used for applications that require stable Pod identities and persistent storage.

Examples:

- Databases
- Distributed databases
- Message brokers
- Stateful services

StatefulSets can use `volumeClaimTemplates` to create a separate PVC for each Pod.

Example:

```yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: database
spec:
  serviceName: database
  replicas: 2
  selector:
    matchLabels:
      app: database
  template:
    metadata:
      labels:
        app: database
    spec:
      containers:
        - name: database
          image: nginx
          volumeMounts:
            - name: database-data
              mountPath: /data
  volumeClaimTemplates:
    - metadata:
        name: database-data
      spec:
        accessModes:
          - ReadWriteOnce
        storageClassName: standard
        resources:
          requests:
            storage: 5Gi
```

This example demonstrates StatefulSet storage configuration. Nginx is used only as a placeholder container image, not as a database.

## 14. Important kubectl Commands

List PersistentVolumes:

```bash
kubectl get pv
```

List PersistentVolumeClaims:

```bash
kubectl get pvc
```

List StorageClasses:

```bash
kubectl get storageclass
```

Describe a PV:

```bash
kub
