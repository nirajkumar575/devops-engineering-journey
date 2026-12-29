# Kubernetes Network Policies

## 1. What is a Network Policy?

A NetworkPolicy is a Kubernetes resource used to control network traffic between Pods and other network endpoints.

It defines which traffic is allowed or denied based on configured rules.

Network Policies can control:

- Ingress traffic: Incoming traffic to selected Pods.
- Egress traffic: Outgoing traffic from selected Pods.

## 2. Why Do We Need Network Policies?

Imagine an application with three components:

- Frontend
- Backend
- Database

The frontend should communicate with the backend.

The backend should communicate with the database.

The frontend should not directly access the database.

Network Policies help enforce this communication model.

## 3. How Network Policies Work

```text
          Internet
             |
             v
         Frontend
             |
             v
          Backend
             |
             v
          Database

Frontend → Backend: Allowed
Backend → Database: Allowed
Frontend → Database: Restricted
```

The actual rules must be configured for the intended traffic.

## 4. Important Network Policy Terms

| Term | Meaning |
|---|---|
| Ingress | Incoming traffic |
| Egress | Outgoing traffic |
| Pod Selector | Selects Pods affected by the policy |
| Namespace Selector | Selects Namespaces |
| IP Block | Selects traffic based on IP ranges |
| Port | Specifies allowed communication ports |

## 5. Create a Default Deny Ingress Policy

This policy selects all Pods in the `default` Namespace and denies ingress traffic to them, unless another applicable policy allows it.

Create `default-deny-ingress.yaml`:

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: default-deny-ingress
  namespace: default
spec:
  podSelector: {}
  policyTypes:
    - Ingress
```

Apply:

```bash
kubectl apply -f default-deny-ingress.yaml
```

## 6. Allow Frontend to Access Backend

Create `allow-frontend-to-backend.yaml`:

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-frontend-to-backend
  namespace: default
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

This policy allows traffic from Pods labeled `app: frontend` to backend Pods on TCP port 8080.

## 7. Allow Backend to Access Database

Create `allow-backend-to-database.yaml`:

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-backend-to-database
  namespace: default
spec:
  podSelector:
    matchLabels:
      app: database
  policyTypes:
    - Ingress
  ingress:
    - from:
        - podSelector:
            matchLabels:
              app: backend
      ports:
        - protocol: TCP
          port: 5432
```

This example allows backend Pods to access database Pods on TCP port 5432.

## 8. Default Deny Egress Policy

This policy selects all Pods in the Namespace and denies outgoing traffic unless another applicable policy allows it.

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: default-deny-egress
  namespace: default
spec:
  podSelector: {}
  policyTypes:
    - Egress
```

Important: If you apply default-deny egress, you may also need explicit rules for DNS and other required external services.

## 9. Important Kubernetes Commands

List Network Policies:

```bash
kubectl get networkpolicies
```

Short form:

```bash
kubectl get netpol
```

Describe a Network Policy:

```bash
kubectl describe networkpolicy allow-frontend-to-backend
```

Apply a Network Policy:

```bash
kubectl apply -f network-policy.yaml
```

Delete a Network Policy:

```bash
kubectl delete networkpolicy allow-frontend-to-backend
```

List Pods with labels:

```bash
kubectl get pods --show-labels
```

Check all Network Policies:

```bash
kubectl get networkpolicies --all-namespaces
```

## 10. Important Network Policy Behavior

1. Network Policies are namespace-scoped.
2. Policies select Pods using labels.
3. Ingress rules control incoming traffic.
4. Egress rules control outgoing traffic.
5. Multiple applicable policies combine their allowed traffic rules.
6. Network Policies are enforced by the network plugin, not automatically by every Kubernetes installation.

## 11. Network Policy Best Practices

1. Start with a clear communication diagram.
2. Apply default-deny policies where appropriate.
3. Allow only required application communication.
4. Use meaningful Pod labels.
5. Allow DNS traffic when egress restrictions require it.
6. Test policies in a non-production environment.
7. Verify that the installed CNI plugin supports NetworkPolicy enforcement.
8. Review policies regularly.

## 12. Interview Questions

**Q1. What is a Kubernetes Network Policy?**

A Network Policy controls network communication to and from selected Pods.

**Q2. What is Ingress traffic?**

Ingress is incoming network traffic to a Pod.

**Q3. What is Egress traffic?**

Egress is outgoing network traffic from a Pod.

**Q4. Does Kubernetes enforce Network Policies automatically?**

No. A compatible network plugin must implement NetworkPolicy enforcement.

**Q5. What is a default-deny policy?**

It selects Pods and blocks the relevant traffic direction unless an applicable Network Policy allows that traffic.

**Q6. Can Network Policies control traffic between Namespaces?**

Yes. Namespace selectors can be used to define cross-Namespace communication rules.

## 13. Practical Lab (For Future Practice)

1. Create frontend, backend, and database Pods.
2. Label each Pod.
3. Apply a default-deny ingress policy.
4. Allow frontend-to-backend communication.
5. Allow backend-to-database communication.
6. Test allowed and blocked connections.
7. Configure egress rules.
8. Verify DNS communication.

## Conclusion

Kubernetes Network Policies provide network-level security for workloads. They help DevOps Engineers implement controlled communication and isolate application components.
