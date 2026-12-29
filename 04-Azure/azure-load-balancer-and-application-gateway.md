# Azure Load Balancer and Application Gateway

## 1. What Is Load Balancing?

Load Balancing is the process of distributing incoming network traffic across multiple servers or application instances.

It helps improve:

- Application availability
- Performance
- Scalability
- Reliability
- Fault tolerance

Example:

An application runs on three servers. Instead of sending all requests to one server, a load balancer distributes traffic across the available servers.

## 2. Why Is Load Balancing Important?

Without load balancing, a single server may receive too many requests.

This can cause:

- High CPU utilization
- Slow response times
- Application failures
- Service downtime

Load balancing helps distribute workloads across multiple healthy instances.

## 3. What Is Azure Load Balancer?

Azure Load Balancer is a Layer 4 load balancing service.

It distributes TCP and UDP traffic across backend resources according to configured rules and health probes.

Important features:

- TCP and UDP load balancing
- Health probes
- Backend pools
- Load balancing rules
- Inbound NAT rules
- High availability scenarios

## 4. Azure Load Balancer Architecture

```text
            Internet
                |
                v
        Azure Load Balancer
                |
        +-------+-------+
        |       |       |
        v       v       v
      VM-1    VM-2    VM-3
        |       |       |
        +-------+-------+
                |
          Backend Pool
```

The load balancer distributes supported network traffic across configured backend instances.

## 5. Types of Azure Load Balancer

### Public Load Balancer

- Uses a public frontend IP address.
- Handles traffic from external clients.
- Can distribute incoming internet traffic to backend resources.

### Internal Load Balancer

- Uses a private frontend IP address.
- Handles traffic from private networks.
- Commonly used for internal applications.

## 6. What Is a Health Probe?

A health probe checks whether backend instances are healthy and available to receive traffic.

Example:

A health probe checks a web application endpoint on port 80.

If a backend instance fails the configured health probe, the load balancer stops sending new traffic to that unhealthy instance.

The exact behavior depends on the configured probe and load balancing rules.

## 7. What Is Azure Application Gateway?

Azure Application Gateway is a Layer 7 web traffic load balancer.

It understands HTTP and HTTPS traffic and supports advanced web application routing.

Important features:

- URL-based routing
- Host-based routing
- TLS termination
- WebSocket support
- Cookie-based session affinity
- Web Application Firewall (WAF) integration

## 8. Application Gateway Architecture

```text
             Internet
                 |
                 v
       Azure Application Gateway
                 |
        +--------+--------+
        |                 |
        v                 v
   /api/* Route       /web/* Route
        |                 |
        v                 v
   API Backend       Web Backend
     Pool               Pool
```

Application Gateway can route requests to different backend pools based on configured rules.

## 9. What Is WAF?

WAF stands for Web Application Firewall.

Azure Application Gateway can integrate with WAF to help protect web applications against common web attacks.

Examples of threats addressed by supported WAF rule sets include:

- SQL injection
- Cross-site scripting (XSS)
- Malicious HTTP requests

WAF helps protect applications, but it does not replace secure application development.

## 10. Load Balancer vs Application Gateway

| Feature | Azure Load Balancer | Application Gateway |
|---|---|---|
| OSI Layer | Layer 4 | Layer 7 |
| Traffic | TCP and UDP | HTTP and HTTPS |
| URL Routing | No | Yes |
| Host-Based Routing | No | Yes |
| TLS Termination | No | Yes |
| WAF | No | Yes, through WAF capability |
| Main Purpose | Network traffic distribution | Web application traffic management |

## 11. Real-World Example

Suppose an organization runs an e-commerce application.

It has:

- Two web servers
- Two API servers
- One database service

Application Gateway can route web traffic based on hostnames or URL paths.

Azure Load Balancer can distribute TCP or UDP traffic across supported backend resources.

The database should be protected using suitable private networking and access controls.

## 12. Azure CLI: Create a Public IP

Example:

```bash
az network public-ip create \
  --resource-group DevOps-Practice-RG \
  --name DevOpsPublicIP \
  --sku Standard \
  --allocation-method Static
```

## 13. Azure CLI: Create a Load Balancer

Example:

```bash
az network lb create \
  --resource-group DevOps-Practice-RG \
  --name DevOpsLoadBalancer \
  --sku Standard \
  --public-ip-address DevOpsPublicIP \
  --frontend-ip-name FrontendIP \
  --backend-pool-name BackendPool
```

This creates a basic load balancer and its frontend and backend pool.

Additional configuration is required to add backend interfaces, probes, and load balancing rules.

## 14. Best Practices

- Use health probes.
- Distribute traffic across multiple healthy instances.
- Configure suitable backend pools.
- Use HTTPS for web applications.
- Enable WAF where appropriate.
- Monitor backend health.
- Design for high availability.
- Review network security rules.
- Test failure scenarios.

## 15. Common Interview Questions

**Q1. What is Load Balancing?**

Load balancing distributes incoming traffic across multiple backend resources.

**Q2. What is Azure Load Balancer?**

It is a Layer 4 service that distributes TCP and UDP traffic.

**Q3. What is Azure Application Gateway?**

It is a Layer 7 web traffic load balancing service that supports advanced HTTP and HTTPS routing.

**Q4. What is the difference between Layer 4 and Layer 7?**

Layer 4 operates at the transport layer using TCP or UDP, while Layer 7 operates at the application layer and can understand HTTP and HTTPS requests.

**Q5. What is a health probe?**

A health probe checks whether a backend instance is healthy and available.

**Q6. What is WAF?**

Web Application Firewall helps protect web applications against common web attacks.

**Q7. Can Application Gateway perform URL-based routing?**

Yes. It can route requests based on URL paths using configured routing rules.

**Q8. When would you use an Internal Load Balancer?**

When traffic should be distributed within a private network rather than directly from the internet.

## 16. Practical Lab (Future Practice)

In a future Azure lab, we will:

1. Create a Virtual Network.
2. Create multiple backend VMs.
3. Configure a Public Load Balancer.
4. Add backend resources.
5. Configure health probes.
6. Create load balancing rules.
7. Test backend availability.
8. Explore Application Gateway and URL-based routing.

Note: Azure Load Balancer and Application Gateway can incur charges. Application Gateway in particular can have significant hourly costs. Check current Azure pricing before creating these resources.

## Conclusion

Azure Load Balancer distributes TCP and UDP traffic at Layer 4.

Azure Application Gateway manages HTTP and HTTPS traffic at Layer 7.

Both services help build scalable and highly available Azure applications.
