# Kubernetes Services and Networking

## 1. What is a Kubernetes Service?

A Kubernetes Service is an abstraction that provides a stable network endpoint to access a group of Pods.

It helps applications communicate with Pods even when Pod IP addresses change.

## 2. Why Do We Need Kubernetes Services?

- Provides stable network access to Pods.
- Enables communication between applications.
- Supports load balancing across matching Pods.
- Helps expose applications outside the cluster.
- Simplifies service discovery.

## 3. Types of Kubernetes Services

### 1. ClusterIP

- Default Service type.
- Exposes an application inside the Kubernetes cluster.
- Used for internal communication between services.

### 2. NodePort

- Exposes a Service on a port of each eligible Node.
- Allows access through Node IP and NodePort.
- Uses a configured or automatically assigned port.

### 3. LoadBalancer

- Exposes a Service externally through a supported load balancer.
- Commonly used in cloud environments.
- Can provision a cloud load balancer when supported by the cluster.

### 4. ExternalName

- Maps a Service to an external DNS name.
- Returns a DNS CNAME record instead of routing to Pods.

## 4. Kubernetes Service YAML Example

Create a file named `service.yaml`.

```yaml
apiVersion: v1
kind: Service
metadata:
  name: nginx-service
spec:
  type: ClusterIP
  selector:
    app: nginx
  ports:
    - protocol: TCP
      port: 80
      targetPort: 80
```

Explanation:

- `type`: Defines the Service type.
- `selector`: Selects Pods with matching labels.
- `port`: Port exposed by the Service.
- `targetPort`: Port on the selected Pods.

## 5. NodePort Service Example

```yaml
apiVersion: v1
kind: Service
metadata:
  name: nginx-nodeport
spec:
  type: NodePort
  selector:
    app: nginx
  ports:
    - port: 80
      targetPort: 80
      nodePort: 30080
```

The NodePort must be within the cluster's configured NodePort range. The default range is usually 30000–32767.

## 6. Important Kubernetes Networking Concepts

### Pod Networking
Each Pod receives its own IP address within the cluster network.

### Service Discovery
Services can be discovered using DNS names inside the cluster.

### DNS
Kubernetes commonly uses CoreDNS to provide service discovery.

### Load Balancing
A Service distributes network traffic across its selected backend Pods.

### Network Policies
Network Policies control traffic between Pods and other network endpoints, when supported by the cluster networking implementation.

## 7. Important Kubernetes Networking Commands

```bash
# List Services
kubectl get services

# List Services with more details
kubectl get svc -o wide

# Describe a Service
kubectl describe service nginx-service

# List Pods with their IP addresses
kubectl get pods -o wide

# List Service endpoints
kubectl get endpoints nginx-service

# List EndpointSlices
kubectl get endpointslices

# Apply Service configuration
kubectl apply -f service.yaml

# Delete a Service
kubectl delete service nginx-service
```

## 8. Service vs Pod

| Pod | Service |
|---|---|
| Runs application containers | Provides stable network access |
| Has a Pod IP address | Has a stable virtual IP or DNS name |
| Can be replaced | Provides a stable access point |
| Hosts application workloads | Routes traffic to selected Pods |

## 9. Kubernetes Services in DevOps

Services are useful for:

- Microservices communication.
- Frontend and backend connectivity.
- Database connectivity.
- Application exposure.
- Internal load balancing.
- Cloud-native deployments.

## 10. Interview Questions

**Q1. What is a Kubernetes Service?**

A Service provides a stable network endpoint for accessing a group of Pods.

**Q2. What is ClusterIP?**

ClusterIP exposes a Service internally within the Kubernetes cluster.

**Q3. What is NodePort?**

NodePort exposes a Service through a port on each eligible Node.

**Q4. What is LoadBalancer?**

LoadBalancer exposes a Service using an external load balancer when supported by the environment.

**Q5. What is ExternalName?**

ExternalName maps a Kubernetes Service to an external DNS name.

**Q6. What is CoreDNS?**

CoreDNS provides DNS-based service discovery inside Kubernetes clusters.

**Q7. What is a selector in a Service?**

A selector identifies the Pods that receive traffic from the Service.

## 11. Practical Lab

Practical implementation will be covered later:

- Create a ClusterIP Service.
- Create a NodePort Service.
- Expose an Nginx application.
- Test communication between Pods and Services.
- Inspect Service endpoints.
- Explore Kubernetes DNS.
