# Kubernetes Ingress and Gateway API

## 1. Introduction

Kubernetes Services provide network access to applications running inside a cluster.

However, production applications often need external HTTP and HTTPS access.

Kubernetes provides Ingress and Gateway API to manage application traffic entering a cluster.

Important concepts:

- Ingress
- Ingress Controller
- Host-based Routing
- Path-based Routing
- TLS Termination
- Gateway API
- HTTPRoute

## 2. What is Ingress?

Ingress is a Kubernetes API resource that manages external HTTP and HTTPS access to Services inside a cluster.

It supports routing traffic based on:

- Hostname
- URL path
- HTTP and HTTPS rules

Example:

A company runs two applications:

- `app.example.com`
- `api.example.com`

Ingress can route requests to different Kubernetes Services based on the hostname.

## 3. What is an Ingress Controller?

An Ingress resource defines routing rules, but it does not implement traffic routing by itself.

An Ingress Controller watches Ingress resources and configures the actual traffic-handling infrastructure.

Examples of Ingress Controller implementations include:

- NGINX Ingress Controller
- Traefik
- HAProxy
- Cloud-provider-specific controllers

Important: Installing an Ingress resource alone does not make routing work. A compatible Ingress Controller must be installed and configured.

## 4. Ingress Architecture

Typical request flow:

1. A user sends an HTTP or HTTPS request.
2. DNS resolves the application hostname.
3. Traffic reaches the external load balancer or entry point.
4. The Ingress Controller receives the request.
5. The controller evaluates the Ingress routing rules.
6. Traffic is forwarded to the matching Kubernetes Service.
7. The Service routes traffic to a healthy application Pod.

## 5. Creating an Ingress Resource

Example:

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: web-ingress
spec:
  ingressClassName: nginx
  rules:
    - host: app.example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: web-service
                port:
                  number: 80
```

Explanation:

- `ingressClassName` identifies the Ingress Controller class.
- `host` defines the hostname.
- `path` defines the URL path.
- `pathType` defines path matching behavior.
- `backend` identifies the destination Service.

The example assumes a compatible controller with the `nginx` IngressClass is installed.

Apply:

```bash
kubectl apply -f ingress.yaml
```

Verify:

```bash
kubectl get ingress
```

Describe:

```bash
kubectl describe ingress web-ingress
```

## 6. Host-Based Routing

Host-based routing sends traffic to different Services depending on the hostname.

Example:

- `app.example.com` → web-service
- `api.example.com` → api-service

YAML:

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: host-ingress
spec:
  ingressClassName: nginx
  rules:
    - host: app.example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: web-service
                port:
                  number: 80

    - host: api.example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: api-service
                port:
                  number: 80
```

## 7. Path-Based Routing

Path-based routing directs requests to different Services based on the URL path.

Example:

- `example.com/` → web-service
- `example.com/api` → api-service

YAML:

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: path-ingress
spec:
  ingressClassName: nginx
  rules:
    - host: example.com
      http:
        paths:
          - path: /api
            pathType: Prefix
            backend:
              service:
                name: api-service
                port:
                  number: 80

          - path: /
            pathType: Prefix
            backend:
              service:
                name: web-service
                port:
                  number: 80
```

Common path types:

| Path Type | Description |
|---|---|
| Exact | Matches the exact URL path |
| Prefix | Matches based on URL path prefixes |
| ImplementationSpecific | Matching behavior depends on the Ingress Controller |

## 8. TLS and HTTPS with Ingress

Ingress supports TLS termination.

TLS allows clients to communicate securely with applications over HTTPS.

A TLS certificate and private key are generally stored in a Kubernetes TLS Secret.

Create a TLS Secret:

```bash
kubectl create secret tls app-tls \
  --cert=tls.crt \
  --key=tls.key
```

Example Ingress configuration:

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: secure-ingress
spec:
  ingressClassName: nginx
  tls:
    - hosts:
        - app.example.com
      secretName: app-tls
  rules:
    - host: app.example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: web-service
                port:
                  number: 80
```

The TLS Secret must exist in the same Namespace as the Ingress.

## 9. Important Ingress Commands

List Ingress resources:

```bash
kubectl get ingress
```

List Ingress resources across Namespaces:

```bash
kubectl get ingress -A
```

Describe an Ingress:

```bash
kubectl describe ingress web-ingress
```

List IngressClasses:

```bash
kubectl get ingressclass
```

Check Services:

```bash
kubectl get services
```

Check Pods:

```bash
kubectl get pods
```

Check controller logs:

```bash
kubectl logs <ingress-controller-pod> -n <controller-namespace>
```

## 10. Limitations of Ingress

Ingress is useful for common HTTP and HTTPS routing, but it has limitations.

Examples:

- It mainly focuses on HTTP and HTTPS.
- Advanced traffic-management features often depend on controller-specific annotations.
- TCP and UDP routing are not standardized through the Ingress API.
- Different controllers can implement additional features differently.

The Gateway API was developed to provide a more expressive and extensible traffic-management model.

## 11. What is Gateway API?

Gateway API is a Kubernetes project that provides a modern and extensible model for managing network traffic.

It supports richer traffic-management capabilities than the traditional Ingress API.

Important Gateway API resources:

- GatewayClass
- Gateway
- HTTPRoute
- GRPCRoute
- TCPRoute
- TLSRoute
- UDPRoute

The availability of individual route types depends on the installed Gateway API version and implementation.

## 12. GatewayClass

GatewayClass defines a class of Gateways and identifies the controller responsible for managing them.

Example:

```yaml
apiVersion: gateway.networking.k8s.io/v1
kind: GatewayClass
metadata:
  name: example-gateway-class
spec:
  controllerName: example.com/gateway-controller
```

Important: `controllerName` is an illustrative placeholder. Replace it with the controller name supported by the installed Gateway implementation.

## 13. Gateway Resource

