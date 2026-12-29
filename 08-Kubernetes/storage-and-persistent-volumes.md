# Kubernetes Storage and Persistent Volumes

## 1. What is Kubernetes Storage?

Kubernetes Storage provides mechanisms to store application data and make it available to Pods.

Container filesystems are generally ephemeral, so persistent storage is required for applications that need data to survive container replacement.

## 2. What is a Persistent Volume (PV)?

A Persistent Volume is a storage resource available in a Kubernetes cluster.

It represents storage provisioned by an administrator or dynamically through a StorageClass.

## 3. What is a Persistent Volume Claim (PVC)?

A Persistent Volume Claim is a request for storage made by an application.

A PVC requests storage capacity and access modes from available storage resources.

## 4. What is a StorageClass?

A StorageClass defines how storage can be dynamically provisioned.

It allows Kubernetes to create storage volumes when applications request them through PVCs.

## 5. Kubernetes Storage Architecture

The storage workflow:

1. Administrator configures storage or a StorageClass.
2. Application creates a Persistent Volume Claim.
3. Kubernetes binds the PVC to a suitable Persistent Volume.
4. A Pod uses the PVC.
5. Application stores data in persistent storage.

## 6. Persistent Volume YAML Example

Create a file named `pv.yaml`.

```yaml
apiVersion: v1
kind: PersistentVolume
metadata:
  name: app-pv
spec:
  capacity:
    storage: 1Gi
  accessModes:
    - ReadWriteOnce
  persistentVolumeReclaimPolicy: Retain
  hostPath:
    path: /mnt/data
    type: DirectoryOrCreate
```

**Note:** This `hostPath` example is for learning on a suitable single-node cluster. It is not a recommended production storage configuration.

## 7. Persistent Volume Claim YAML Example

Create a file named `pvc.yaml`.

```yaml
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: app-pvc
spec:
  accessModes:
    - ReadWriteOnce
  resources:
    requests:
      storage: 1Gi
```

## 8. Using PVC in a Pod

Example:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: storage-pod
spec:
  containers:
    - name: nginx
      image: nginx
      volumeMounts:
        - mountPath: /usr/share/nginx/html
          name: app-storage
  volumes:
    - name: app-storage
      persistentVolumeClaim:
        claimName: app-pvc
```

## 9. Kubernetes Storage Access Modes

| Access Mode | Meaning |
|---|---|
| ReadWriteOnce (RWO) | Read-write mount by one node |
| ReadOnlyMany (ROX) | Read-only mount by multiple nodes |
| ReadWriteMany (RWX) | Read-write mount by multiple nodes |
| ReadWriteOncePod (RWOP) | Read-write mount by one Pod |

Actual support depends on the storage driver.

## 10. Persistent Volume Reclaim Policies

### Retain
Keeps the underlying storage resource after the PVC is deleted. Manual cleanup may be required.

### Delete
Deletes the associated storage asset when supported by the provisioner.

### Recycle
An older policy that is deprecated and should not be used for new configurations.

## 11. Important Kubernetes Storage Commands

```bash
# List Persistent Volumes
kubectl get pv

# List Persistent Volume Claims
kubectl get pvc

# List StorageClasses
kubectl get storageclass

# Describe a Persistent Volume
kubectl describe pv app-pv

# Describe a Persistent Volume Claim
kubectl describe pvc app-pvc

# Apply Persistent Volume configuration
kubectl apply -f pv.yaml

# Apply Persistent Volume Claim configuration
kubectl apply -f pvc.yaml
```

## 12. PV vs PVC vs StorageClass

| Component | Purpose |
|---|---|
| PV | Represents available storage |
| PVC | Requests storage for an application |
| StorageClass | Defines dynamic storage provisioning |

## 13. Kubernetes Storage in DevOps

Kubernetes Storage is important for:

- Database applications.
- Stateful applications.
- Persistent application data.
- Backup and recovery.
- Cloud storage integration.
- Production workloads.

## 14. Interview Questions

**Q1. What is a Persistent Volume?**

A PV is a storage resource available in a Kubernetes cluster.

**Q2. What is a Persistent Volume Claim?**

A PVC is a request for storage made by an application.

**Q3. What is a StorageClass?**

A StorageClass defines how storage is dynamically provisioned.

**Q4. Why do we need persistent storage?**

To preserve application data when containers or Pods are replaced.

**Q5. What is the difference between PV and PVC?**

PV represents storage, while PVC requests storage.

**Q6. What is dynamic provisioning?**

It automatically creates storage resources when a PVC requests storage through a suitable StorageClass.

## 15. Practical Lab

Practical implementation will be covered later:

- Explore Kubernetes StorageClasses.
- Create a Persistent Volume.
- Create a Persistent Volume Claim.
- Attach PVC to a Pod.
- Store application data.
- Test data persistence after Pod replacement.
