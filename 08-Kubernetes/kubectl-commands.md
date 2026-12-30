# kubectl Commands – Complete Guide

## 1. What is kubectl?

kubectl is the command-line tool used to communicate with and manage Kubernetes clusters.

It communicates with the Kubernetes API Server to create, update, delete, and inspect Kubernetes resources.

Common operations include:

- Managing Pods.
- Managing Deployments.
- Managing Services.
- Inspecting Nodes.
- Viewing application logs.
- Troubleshooting cluster issues.
- Applying YAML configuration files.

## 2. kubectl Command Syntax

General syntax:

```bash
kubectl [command] [TYPE] [NAME] [flags]
```

Example:

```bash
kubectl get pods
```

Explanation:

- `kubectl`: Kubernetes command-line tool.
- `get`: Retrieves resources.
- `pods`: Resource type.

## 3. Check Kubernetes Version

```bash
kubectl version
```

Displays client and server version information.

```bash
kubectl version --client
```

Displays only the client version.

## 4. Cluster Information Commands

```bash
kubectl cluster-info
```

Displays Kubernetes cluster information.

```bash
kubectl get nodes
```

Lists all Nodes.

```bash
kubectl get nodes -o wide
```

Displays additional Node information.

```bash
kubectl describe node <node-name>
```

Displays detailed information about a specific Node.

## 5. Pod Management Commands

List Pods:

```bash
kubectl get pods
```

List Pods in all namespaces:

```bash
kubectl get pods -A
```

Display additional information:

```bash
kubectl get pods -o wide
```

Describe a Pod:

```bash
kubectl describe pod <pod-name>
```

Create a Pod:

```bash
kubectl run nginx --image=nginx
```

Delete a Pod:

```bash
kubectl delete pod <pod-name>
```

Get Pod YAML:

```bash
kubectl get pod <pod-name> -o yaml
```

## 6. Deployment Management Commands

List Deployments:

```bash
kubectl get deployments
```

Create a Deployment:

```bash
kubectl create deployment nginx --image=nginx
```

Scale a Deployment:

```bash
kubectl scale deployment nginx --replicas=3
```

Update an image:

```bash
kubectl set image deployment/nginx nginx=nginx:stable
```

Check rollout status:

```bash
kubectl rollout status deployment/nginx
```

View rollout history:

```bash
kubectl rollout history deployment/nginx
```

Undo the previous rollout:

```bash
kubectl rollout undo deployment/nginx
```

Delete a Deployment:

```bash
kubectl delete deployment nginx
```

## 7. Service Management Commands

List Services:

```bash
kubectl get services
```

Create a Service:

```bash
kubectl expose deployment nginx --port=80 --type=NodePort
```

Describe a Service:

```bash
kubectl describe service nginx
```

Delete a Service:

```bash
kubectl delete service nginx
```

## 8. Namespace Management Commands

List Namespaces:

```bash
kubectl get namespaces
```

Create a Namespace:

```bash
kubectl create namespace dev
```

Get Pods from a Namespace:

```bash
kubectl get pods -n dev
```

Delete a Namespace:

```bash
kubectl delete namespace dev
```

Set the default Namespace for the current context:

```bash
kubectl config set-context --current --namespace=dev
```

## 9. Logs and Troubleshooting Commands

View Pod logs:

```bash
kubectl logs <pod-name>
```

Follow logs:

```bash
kubectl logs -f <pod-name>
```

View logs of a specific container:

```bash
kubectl logs <pod-name> -c <container-name>
```

View previous container logs:

```bash
kubectl logs <pod-name> --previous
```

Execute a command inside a container:

```bash
kubectl exec -it <pod-name> -- /bin/sh
```

Describe a Pod:

```bash
kubectl describe pod <pod-name>
```

View cluster events:

```bash
kubectl get events -A
```

## 10. YAML Configuration Commands

Apply a YAML file:

```bash
kubectl apply -f deployment.yaml
```

Delete resources defined in a YAML file:

```bash
kubectl delete -f deployment.yaml
```

View the YAML definition:

```bash
kubectl get deployment nginx -o yaml
```

Validate and preview changes:

```bash
kubectl apply --dry-run=server -f deployment.yaml
```

Generate YAML without creating the resource:

```bash
kubectl create deployment nginx --image=nginx --dry-run=client -o yaml
```

## 11. Resource Monitoring Commands

View CPU and memory usage of Nodes:

```bash
kubectl top nodes
```

View CPU and memory usage of Pods:

```bash
kubectl top pods
```

Note: These commands generally require Metrics Server or another supported metrics provider.

## 12. Configuration and Context Commands

View current context:

```bash
kubectl config current-context
```

List available contexts:

```bash
kubectl config get-contexts
```

View cluster configuration:

```bash
kubectl config view
```

Switch context:

```bash
kubectl config use-context <context-name>
```

Be careful when sharing kubeconfig output because it may contain sensitive connection information.

## 13. Useful Output Formats

Display resources as JSON:

```bash
kubectl get pods -o json
```

Display resources as YAML:

```bash
kubectl get pods -o yaml
```

Display resources in wide format:

```bash
kubectl get pods -o wide
```

Watch resources for changes:

```bash
kubectl get pods -w
```

## 14. Important kubectl Shortcuts

| Short Form | Resource |
|---|---|
| po | pods |
| deploy | deployments |
| svc | services |
| ns | namespaces |
| no | nodes |
| rs | replicasets |
| cm | configmaps |
| secret | secrets |
| pv | persistentvolumes |
| pvc | persistentvolumeclaims |

Example:

```bash
kubectl get po
kubectl get deploy
kubectl get svc
kubectl get ns
```

## 15. Practical Command Workflow

Example workflow for deploying an Nginx application:

**Step 1: Create Deployment**

```bash
kubectl create deployment nginx --image=nginx
```

**Step 2: Check Deployment**

```bash
kubectl get deployments
```

**Step 3: Check Pods**

```bash
kubectl get pods
```

**Step 4: Expose Application**

```bash
kubectl expose deployment nginx --port=80 --type=NodePort
```

**Step 5: Check Service**

```bash
kubectl get services
```

**Step 6: Inspect Application Pod**

```bash
kubectl describe pod <pod-name>
```

**Step 7: View Application Logs**

```bash
kubectl logs <pod-name>
```

**Step 8: Delete Practice Resources**

```bash
kubectl delete service nginx
kubectl delete deployment nginx
```

## 16. Important kubectl Best Practices

- Use the correct Kubernetes context before running commands.
- Specify namespaces explicitly when managing production resources.
- Prefer declarative YAML configurations for repeatable deployments.
- Use `kubectl describe` to investigate resource issues.
- Check logs before restarting containers.
- Use dry-run options to preview changes.
- Avoid exposing sensitive information from kubeconfig files.
- Use RBAC and least-privilege access.
- Be careful with delete commands in production.

## 17. kubectl Interview Questions

**Q1. What is kubectl?**

kubectl is the command-line tool used to communicate with Kubernetes clusters.

**Q2. How do you list all Pods?**

```bash
kubectl get pods -A
```

**Q3. How do you check Nodes?**

```bash
kubectl get nodes
```

**Q4. How do you view Pod logs?**

```bash
kubectl logs <pod-name>
```

**Q5. How do you describe a Pod?**

```bash
kubectl describe pod <pod-name>
```

**Q6. How do you scale a Deployment?**

```bash
kubectl scale deployment nginx --replicas=3
```

**Q7. How do you apply a YAML file?**

```bash
kubectl apply -f deployment.yaml
```

**Q8. How do you check Deployment rollout status?**

```bash
kubectl rollout status deployment/nginx
```

**Q9. How do you switch Kubernetes context?**

```bash
kubectl config use-context <context-name>
```

**Q10. How do you check application resource usage?**

```bash
kubectl top pods
```

## 18. Key Takeaways

- kubectl is the primary Kubernetes command-line tool.
- `get` retrieves resource information.
- `describe` displays detailed resource information.
- `apply` creates or updates resources from configuration files.
- `delete` removes resources.
- `logs` displays container logs.
- `exec` executes commands inside containers.
- `rollout` manages Deployment rollout operations.
- `config` manages Kubernetes contexts and configuration.
