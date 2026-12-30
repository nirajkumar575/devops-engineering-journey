# Kubernetes Services and Networking

## 1. Introduction

Kubernetes Networking allows Pods, Services, and external clients to communicate with each other.

Kubernetes provides a networking model that enables:

- Pod-to-Pod communication.
- Pod-to-Service communication.
- External access to applications.
- Service discovery.
- Load balancing.
- Network traffic control.

Networking is an important part of Kubernetes cluster administration.

## 2. Kubernetes Networking Model

Kubernetes networking follows a simple model:

- Every Pod receives its own IP address.
- Pods can communicate with other Pods without Network Address Translation (NAT) in a conformant cluster networking implementation.
- Containers inside the same Pod share the Pod network namespace.
- Services provide stable network endpoints for accessing Pods.

Example:

```text
             Kubernetes Cluster
                     |
          +----------+----------+
          |                     |
        Node 1                Node 2
          |                     |
      +---+---+             +---+---+
      |       |             |       |
    Pod A   Pod B          Pod C   Pod D
      |       |             |       |
      +-------+-------------+-------+
             Pod Networking
```

## 3. What is a Kubernetes Service?

A Kubernetes Service is an abstraction that provides a stable network endpoint for accessing a group of Pods.

Pods are temporary resources. Their IP addresses may change when they are replaced.

A Service provides a consistent way to reach matching Pods.

### Why do we need Services?

Suppose an application has three Pods:

- Pod 1: 10.244.1.10
- Pod 2: 10.244.1.11
- Pod 3: 10.244.2.10

If a Pod is replaced, its IP address may change.

Instead of directly connecting to individual Pod IP addresses, applications can connect through a Service.

## 4. Types of Kubernetes Services

Kubernetes supports four main Service types:

1. ClusterIP
2. NodePort
3. LoadBalancer
4. ExternalName

### 4.1 ClusterIP

ClusterIP is the default Service type.

It exposes an application inside the Kubernetes cluster.

External clients cannot normally access it directly.

Example YAML:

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
    - port: 80
      targetPort: 80
      protocol: TCP
```

Create Service:

```bash
kubectl apply -f nginx-service.yaml
```

Check Service:

```bash
kubectl get services
```

### 4.2 NodePort

NodePort exposes a Service through a port on each eligible Node.

The default NodePort range is 30000–32767, unless the cluster is configured differently.

Example YAML:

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
      protocol: TCP
```

Apply:

```bash
kubectl apply -f nginx-nodeport.yaml
```

Access pattern:

```text
http://<node-ip>:30080
```

Actual accessibility depends on Node networking and firewall configuration.

### 4.3 LoadBalancer

LoadBalancer exposes a Service using an external load balancer when supported by the infrastructure or cloud provider.

Example YAML:

```yaml
apiVersion: v1
kind: Service
metadata:
  name: nginx-loadbalancer
spec:
  type: LoadBalancer
  selector:
    app: nginx
  ports:
    - port: 80
      targetPort: 80
      protocol: TCP
```

Apply:

```bash
kubectl apply -f nginx-loadbalancer.yaml
```

Check external address:

```bash
kubectl get services
```

In cloud environments, creating a LoadBalancer Service may provision billable infrastructure.

### 4.4 ExternalName

ExternalName maps a Service to an external DNS name.

It does not create a normal Pod-backed Service or proxy traffic.

Example:

```yaml
apiVersion: v1
kind: Service
metadata:
  name: external-database
spec:
  type: ExternalName
  externalName: database.example.com
```

Applications can use the Kubernetes Service DNS name to resolve the external hostname.

## 5. Service Comparison

| Service Type | Purpose | Typical Access |
|---|---|---|
| ClusterIP | Internal cluster access | Cluster IP and DNS |
| NodePort | Expose Service on Node ports | Node IP and port |
| LoadBalancer | External load balancing | External load balancer address |
| ExternalName | DNS alias to external hostname | DNS resolution |

## 6. Service Selectors and Endpoints

Services use label selectors to identify matching Pods.

Example Pod labels:

```yaml
metadata:
  labels:
    app: nginx
```

Service selector:

```yaml
selector:
  app: nginx
```

The Service routes traffic to eligible matching Pod endpoints.

Check EndpointSlices:

```bash
kubectl get endpointslices
```

Check a specific Service:

```bash
kubectl get endpointslices \
  -l kubernetes.io/service-name=nginx-service
```

EndpointSlices represent the backend endpoints associated with Services.

## 7. Kubernetes DNS and Service Discovery

Kubernetes provides internal DNS-based service discovery.

A Service can generally be accessed using:

```text
<service-name>.<namespace>.svc.cluster.local
```

Example:

```text
nginx-service.default.svc.cluster.local
```

If the application is in the same namespace, it can usually use:

```text
nginx-service
```

Check DNS Pods:

```bash
kubectl get pods -n kube-system
```

CoreDNS is commonly used to provide cluster DNS.

## 8. Pod-to-Pod Communication

Pods communicate using Pod IP addresses through the cluster network.

Example:

```text
Pod A
10.244.1.10
    |
    | Network Communication
    |
Pod B
10.244.2.10
```

The CNI networking implementation provides Pod networking.

Examples of CNI implementations:

- Calico
- Cilium
- Flannel

## 9. What is Ingress?

Ingress is a Kubernetes API resource that manages HTTP and HTTPS access to Services.

It commonly supports:

- Host-based routing.
- Path-based routing.
- TLS termination.
- Centralized HTTP/HTTPS entry points.

Ingress requires an Ingress Controller to implement its routing behavior.

Example:

```text
                 Internet
                    |
                    |
              Ingress Controller
                    |
             Kubernetes Ingress
                    |
             +------+------+
             |             |
         Frontend        Backend
          Service        Service
             |             |
           Pods           Pods
```

Example Ingress YAML:

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: nginx-ingress
spec:
  ingressClassName: nginx
  rules:
    - host: example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: nginx-service
                port:
                  number: 80
```

This example assumes a compatible Ingress Controller is installed and configured.

Apply:

```bash
kubectl apply -f nginx-ingress.yaml
```

Check Ingress:

```bash
kubectl get ingress
```

**Important:** Kubernetes Ingress is stable, but the API is frozen. Gateway API is the newer, more expressive approach to Kubernetes traffic management.

## 10. What is a Network Policy?

NetworkPolicy controls network communication involving Pods.

It can restrict incoming and outgoing traffic based on configured rules.

NetworkPolicies require a networking implementation that supports them.

Example:

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-frontend-to-backend
spec:
  podSelector:
    matchLabels:
      app: backend
  policyTypes:
    - Ingress
  ingress:
    - from:
        - podSelector:
            matchLabels:
              app: frontend
      ports:
        - protocol: TCP
          port: 8080
```

This policy allows ingress traffic to selected backend Pods from frontend Pods on TCP port 8080.

## 11. Port Types in Kubernetes

Kubernetes Services use different port fields.

| Port | Meaning |
|---|---|
| port | Port exposed by the Service |
| targetPort | Port on the selected Pod |
| nodePort | Port exposed on Kubernetes Nodes |

Example:

```yaml
ports:
  - port: 80
    targetPort: 8080
    nodePort: 30080
```

Traffic flow:

```text
Client
  |
  v
NodePort: 30080
  |
  v
Service Port: 80
  |
  v
Pod TargetPort: 8080
```

## 12. Kubernetes Networking Troubleshooting

Common problems:

| Problem | Possible Cause |
|---|---|
| Service has no endpoints | Selector does not match Pods |
| Pod cannot communicate | CNI or NetworkPolicy issue |
| DNS resolution fails | CoreDNS or DNS configuration issue |
| External access fails | LoadBalancer, firewall, or routing issue |
| Connection refused | Application not listening on targetPort |
| Ingress not working | Missing or misconfigured Ingress Controller |

Useful commands:

```bash
kubectl get services -A
kubectl describe service <service-name>
kubectl get endpointslices
kubectl get pods -A
kubectl get ingress -A
kubectl get networkpolicies -A
kubectl get pods -n kube-system
kubectl get events -A
```

## 13. Practical Service Workflow

Create a Deployment:

```bash
kubectl create deployment nginx --image=nginx:stable
```

Expose it internally:

```bash
kubectl expose deployment nginx \
  --name=nginx-service \
  --port=80 \
  --target-port=80 \
  --type=ClusterIP
```

Check Service:

```bash
kubectl get services
```

Check endpoints:

```bash
kubectl get endpointslices \
  -l kubernetes.io/service-name=nginx-service
```

Delete practice resources:

```bash
kubectl delete service nginx-service
kubectl delete deployment nginx
```

## 14. Kubernetes Networking Best Practices

- Use ClusterIP for internal application communication.
- Use LoadBalancer only when external access is required.
- Use Ingress or Gateway API for HTTP/HTTPS routing.
- Use NetworkPolicies to restrict unnecessary traffic.
- Use DNS names instead of hardcoded Pod IP addresses.
- Configure correct Service selectors and targetPorts.
- Protect public application endpoints.
- Monitor network traffic and DNS health.
- Use TLS for secure external communication.
- Review cloud load balancer costs.

## 15. Interview Questions

**Q1. What is a Kubernetes Service?**

A Service provides a stable network endpoint for accessing a group of Pods.

**Q2. What is ClusterIP?**

ClusterIP exposes a Service internally within the Kubernetes cluster.

**Q3. What is NodePort?**

NodePort exposes a Service through a port on Kubernetes Nodes.

**Q4. What is LoadBalancer?**

LoadBalancer exposes a Service through an external load balancer when supported by the infrastructure.

**Q5. What is ExternalName?**

ExternalName maps a Kubernetes Service to an external DNS hostname.

**Q6. What is Ingress?**

Ingress manages HTTP and HTTPS routing to Kubernetes Services through an Ingress Controller.

**Q7. What is CoreDNS?**

CoreDNS provides DNS-based service discovery inside Kubernetes clusters.

**Q8. What is a NetworkPolicy?**

NetworkPolicy controls selected Pod network traffic based on ingress and egress rules.

**Q9. What is targetPort?**

targetPort is the port on the selected Pod to which Service traffic is forwarded.

**Q10. What is the difference between Ingress and Service?**

A Service provides network access to Pods, while Ingress manages HTTP/HTTPS routing to Services.

## 16. Key Takeaways

- Kubernetes networking enables communication between Pods and Services.
- Every Pod receives its own IP address.
- Services provide stable network endpoints.
- ClusterIP provides internal access.
- NodePort exposes a Service on Node ports.
- LoadBalancer provides external load balancing.
- ExternalName provides DNS aliasing.
- CoreDNS supports service discovery.
- Ingress manages HTTP and HTTPS routing.
- NetworkPolicies help secure Pod communication.
