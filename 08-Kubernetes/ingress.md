# Kubernetes Ingress

## 1. What is Kubernetes Ingress?

Ingress is a Kubernetes API object that manages external HTTP and HTTPS access to services running inside a Kubernetes cluster.

It allows users to access applications using domain names and URL paths.

For example:

- `app.example.com` → Frontend application
- `api.example.com` → Backend application
- `example.com/admin` → Admin application

Ingress helps manage external application traffic through routing rules.

## 2. Why Use Ingress?

Ingress provides:

- Domain-based routing.
- Path-based routing.
- HTTPS and TLS termination.
- Centralized HTTP/HTTPS traffic management.
- Access to multiple services through one entry point.

## 3. What is an Ingress Controller?

An Ingress resource defines routing rules, but it does not process traffic by itself.

An Ingress Controller watches Ingress resources and implements those rules.

Examples include:

- NGINX Ingress Controller.
- Traefik.
- HAProxy Ingress.
- Cloud-provider-specific controllers.

**Important:** Creating an Ingress resource alone does not make an application externally accessible. A compatible Ingress Controller must be installed and configured.

## 4. How Ingress Works

1. A user sends an HTTP or HTTPS request.
2. The request reaches the Ingress Controller.
3. The controller checks the Ingress routing rules.
4. It forwards the request to the matching Kubernetes Service.
5. The Service routes traffic to the application Pods.

## 5. Ingress Architecture

```text
             Internet User
                   |
                   v
             Domain Request
                   |
                   v
            Ingress Controller
                   |
             Ingress Rules
                   |
          +--------+--------+
          |                 |
          v                 v
    Frontend Service   Backend Service
          |                 |
          v                 v
     Frontend Pods     Backend Pods
```

## 6. Create an Ingress Resource

Before creating an Ingress, make sure the following resources exist:

- A running Kubernetes cluster.
- An installed Ingress Controller.
- A Service named `frontend-service`.
- A Service named `backend-service`.
- Both Services are in the `development` namespace.

Create a file named `ingress.yaml`:

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: application-ingress
  namespace: development
spec:
  ingressClassName: nginx
  rules:
    - host: app.example.com
      http:
        paths:
          - path: /frontend
            pathType: Prefix
            backend:
              service:
                name: frontend-service
                port:
                  number: 80
          - path: /api
            pathType: Prefix
            backend:
              service:
                name: backend-service
                port:
                  number: 80
```

Apply:

```bash
kubectl apply -f ingress.yaml
```

Verify:

```bash
kubectl get ingress -n development
```

## 7. Understanding Ingress YAML

| Field | Purpose |
|---|---|
| `apiVersion` | Kubernetes API version |
| `kind` | Resource type |
| `metadata.name` | Ingress name |
| `namespace` | Namespace |
| `ingressClassName` | Selects the Ingress Controller class |
| `host` | Domain name |
| `path` | URL path |
| `pathType` | How the path is matched |
| `backend.service.name` | Destination Service |
| `backend.service.port` | Destination Service port |

## 8. Path Types

Kubernetes supports three Ingress path types:

### Exact

Matches an exact URL path.

```yaml
path: /login
pathType: Exact
```

### Prefix

Matches a URL path prefix based on path elements.

```yaml
path: /api
pathType: Prefix
```

### ImplementationSpecific

Matching behavior depends on the Ingress Controller implementation.

```yaml
path: /api
pathType: ImplementationSpecific
```

## 9. HTTPS Configuration Using TLS

Ingress can terminate HTTPS traffic using a TLS Secret.

Create a TLS Secret separately:

```bash
kubectl create secret tls application-tls \
  --cert=tls.crt \
  --key=tls.key \
  -n development
```

Example Ingress TLS configuration:

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: secure-ingress
  namespace: development
spec:
  ingressClassName: nginx
  tls:
    - hosts:
        - app.example.com
      secretName: application-tls
  rules:
    - host: app.example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: frontend-service
                port:
                  number: 80
```

The TLS Secret must contain a valid certificate and private key for the configured hostname.

## 10. Useful Ingress Commands

List Ingress resources:

```bash
kubectl get ingress -n development
```

Describe an Ingress:

```bash
kubectl describe ingress application-ingress -n development
```

List Ingress Controllers:

```bash
kubectl get pods -A
```

Check Ingress Classes:

```bash
kubectl get ingressclass
```

Delete an Ingress:

```bash
kubectl delete ingress application-ingress -n development
```

## 11. Ingress vs Service

| Feature | Service | Ingress |
|---|---|---|
| Purpose | Exposes Pods | Routes external HTTP/HTTPS traffic |
| Traffic | Multiple types | Primarily HTTP/HTTPS |
| Domain routing | Not built in | Supported |
| Path routing | Not built in | Supported |
| TLS termination | Not its primary role | Supported |

## 12. Ingress vs LoadBalancer

- A LoadBalancer Service exposes a Service through an external load balancer when supported by the cluster environment.
- Ingress provides HTTP/HTTPS routing rules to multiple Services through an Ingress Controller.
- Ingress Controllers may themselves be exposed using a LoadBalancer Service.

## 13. Best Practices

- Use a maintained Ingress Controller.
- Configure TLS for production applications.
- Use meaningful hostnames and routing rules.
- Keep TLS certificates secure.
- Monitor Ingress Controller logs.
- Avoid exposing internal services unnecessarily.
- Validate routing rules before production deployment.

## 14. Common Interview Questions

**Q1. What is Kubernetes Ingress?**

Ingress manages external HTTP and HTTPS access to Kubernetes Services using routing rules.

**Q2. What is an Ingress Controller?**

It is the component that implements Ingress rules and routes incoming traffic.

**Q3. Can Ingress work without an Ingress Controller?**

No. An Ingress resource alone does not process traffic.

**Q4. What is path-based routing?**

It routes requests to different Services based on URL paths.

**Q5. What is TLS in Ingress?**

TLS provides encrypted HTTPS communication between clients and the Ingress endpoint.

**Q6. What is the difference between Ingress and NodePort?**

NodePort exposes a Service on a port of each Node, while Ingress provides HTTP/HTTPS routing through an Ingress Controller.

## 15. Practical Lab

1. Create frontend and backend Deployments.
2. Expose both using ClusterIP Services.
3. Install a compatible Ingress Controller.
4. Create an Ingress resource with domain-based routing.
5. Add path-based routing for `/frontend` and `/api`.
6. Test the routing rules.
7. Configure HTTPS using a TLS Secret.

## Conclusion

Kubernetes Ingress provides a flexible way to manage external HTTP and HTTPS traffic.

It is widely used to route requests to multiple applications through a common entry point.
