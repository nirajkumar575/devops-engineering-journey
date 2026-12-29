# Azure Front Door, CDN and Traffic Manager

## 1. Introduction

When an application serves users from different locations, it must provide:

- Fast response times.
- High availability.
- Reliable traffic distribution.
- Protection against common web attacks.
- Improved application performance.

Azure provides services such as:

- Azure Front Door
- Azure CDN
- Azure Traffic Manager

These services help improve application delivery and availability.

## 2. What is Azure Front Door?

Azure Front Door is a global application delivery service that provides:

- Global HTTP and HTTPS load balancing.
- Web application acceleration.
- SSL/TLS termination.
- Web Application Firewall (WAF) integration.
- Intelligent routing to application origins.
- Health monitoring and failover.

Example architecture:

```text
Users Around the World
          |
          v
    Azure Front Door
          |
          v
    Global Routing
          |
     +----+----+
     |         |
     v         v
Region 1    Region 2
     |         |
     v         v
 App A       App B
```

If one application origin becomes unhealthy, Front Door can route traffic to another healthy origin according to its configuration.

## 3. What is Azure CDN?

CDN stands for Content Delivery Network.

A CDN stores or caches content at distributed edge locations so users can retrieve content from a location closer to them.

Common CDN content:

- Images
- CSS files
- JavaScript files
- Videos
- Static website assets
- Other cacheable content

Example:

```text
User in India
      |
      v
Nearest CDN Edge
      |
      v
Cached Website Content
```

If the requested content is not cached, the CDN may retrieve it from the origin.

## 4. What is Azure Traffic Manager?

Azure Traffic Manager is a DNS-based traffic load balancer.

It directs DNS queries to application endpoints based on configured routing methods and endpoint health.

It supports routing methods such as:

| Routing Method | Purpose |
|---|---|
| Priority | Sends traffic to the highest-priority healthy endpoint |
| Weighted | Distributes traffic according to assigned weights |
| Performance | Routes users toward the endpoint with the lowest network latency |
| Geographic | Routes users based on their geographic location |
| Multivalue | Returns multiple healthy IPv4 or IPv6 endpoints |
| Subnet | Routes based on the source IP address range |

Traffic Manager works at the DNS level rather than proxying application traffic.

## 5. Azure Front Door vs CDN vs Traffic Manager

| Feature | Front Door | CDN | Traffic Manager |
|---|---|---|---|
| Main purpose | Global application delivery | Content caching | DNS-based traffic routing |
| Layer | Layer 7 | Content delivery at edge | DNS |
| Caching | Supported | Core capability | No |
| WAF | Supported | Depends on CDN offering | No |
| Health-based routing | Yes | Origin configuration varies | Yes |
| Common use | Global web applications | Static content delivery | Multi-region DNS routing |

## 6. What is an Origin?

An origin is the backend endpoint from which Front Door or a CDN retrieves content.

Examples:

- Azure App Service
- Azure Storage Static Website
- Azure API Management
- A publicly reachable application endpoint

Example:

```text
User
 |
 v
Azure Front Door
 |
 v
Origin Group
 |
 +---- App Service India
 |
 +---- App Service Europe
```

## 7. What is an Origin Group?

An Origin Group is a collection of backend origins managed together.

It can provide:

- Health probes.
- Load balancing.
- Priority-based failover.
- Origin selection.

Health probes help determine whether an origin is healthy.

## 8. What is WAF?

WAF stands for Web Application Firewall.

It protects web applications against common web-based attacks.

Examples:

- SQL Injection
- Cross-Site Scripting (XSS)
- Malicious HTTP requests
- Suspicious request patterns

Azure Front Door supports WAF policies.

WAF should be configured and monitored carefully to reduce false positives and ensure legitimate traffic is not blocked.

## 9. Azure Front Door Architecture

Example for an ASP.NET Core application:

```text
Users
  |
  v
Azure Front Door
  |
  v
WAF Policy
  |
  v
Origin Group
  |
  +----------------+
  |                |
  v                v
App Service 1   App Service 2
  |                |
  v                v
Application     Application
```

Benefits:

- Global application entry point.
- Better availability.
- Improved routing.
- Centralized TLS configuration.
- Web application protection.

## 10. Azure Traffic Manager Architecture

```text
          Users
            |
            v
     DNS Resolution
            |
            v
    Azure Traffic Manager
            |
       +----+----+
       |         |
       v         v
   Region 1   Region 2
       |         |
       v         v
    App A      App B
```

Traffic Manager returns an endpoint based on its routing method and health status.

Because it uses DNS, clients and DNS resolvers may cache responses according to TTL settings.

## 11. Azure CLI Commands

### List Front Door Profiles

```bash
az afd profile list \
  --resource-group DevOps-Practice-RG \
  --output table
```

### Show Front Door Profiles

```bash
az afd profile show \
  --profile-name my-frontdoor \
  --resource-group DevOps-Practice-RG
```

### List Traffic Manager Profiles

```bash
az network traffic-manager profile list \
  --resource-group DevOps-Practice-RG \
  --output table
```

### Show Traffic Manager Profile

```bash
az network traffic-manager profile show \
  --name my-traffic-manager \
  --resource-group DevOps-Practice-RG
```

### List CDN Profiles

```bash
az cdn profile list \
  --resource-group DevOps-Practice-RG \
  --output table
```

Replace example names with your actual resource names.

Note: Azure Front Door and Azure CDN offerings have different product capabilities and lifecycle considerations. Check current service documentation before selecting a deployment option.

## 12. Common Use Cases

| Scenario | Suitable Service |
|---|---|
| Global web application routing | Azure Front Door |
| Static content acceleration | CDN |
| DNS-based multi-region failover | Traffic Manager |
| Global HTTP routing with WAF | Azure Front Door |
| DNS-based geographic routing | Traffic Manager |

## 13. Security Best Practices

- Use HTTPS for application traffic.
- Configure TLS certificates correctly.
- Enable and tune WAF policies where appropriate.
- Restrict direct access to backend origins when possible.
- Configure health probes.
- Monitor origin health and routing behavior.
- Use secure origin authentication where supported.
- Review caching rules to avoid caching sensitive user-specific data.

## 14. Common Troubleshooting

| Problem | Possible Reason |
|---|---|
| Website is unavailable | Origin health or application failure |
| Old content is displayed | Cached content |
| Traffic reaches the wrong region | Routing configuration or DNS caching |
| WAF blocks valid requests | Rule configuration or false positive |
| HTTPS certificate error | Certificate or custom domain configuration |
| Failover is delayed | Health probe interval or DNS TTL |

## 15. Interview Questions and Answers

**Q1. What is Azure Front Door?**

It is a global application delivery service for HTTP and HTTPS applications.

**Q2. What is CDN?**

A Content Delivery Network caches content at distributed edge locations to improve delivery performance.

**Q3. What is Azure Traffic Manager?**

It is a DNS-based traffic routing service that directs users to endpoints based on routing rules and health.

**Q4. What is the difference between Front Door and Traffic Manager?**

Front Door is a global Layer 7 application delivery service, while Traffic Manager works at the DNS level.

**Q5. What is an Origin?**

An origin is the backend endpoint that serves application content.

**Q6. What is an Origin Group?**

It is a collection of backend origins with health monitoring and routing configuration.

**Q7. What is WAF?**

A Web Application Firewall helps protect web applications against common web attacks.

**Q8. What is a Health Probe?**

It checks whether an application endpoint is healthy and available.

**Q9. What is DNS-based routing?**

It uses DNS responses to direct users toward selected endpoints.

**Q10. Why is CDN useful?**

It reduces latency and improves content delivery by caching content closer to users.

## 16. Future Practical Lab

In a future lab, we will:

1. Inspect Azure Front Door concepts.
2. Understand origins and origin groups.
3. Configure health probes conceptually.
4. Learn CDN caching behavior.
5. Compare Traffic Manager routing methods.
6. Design a multi-region application architecture.
7. Review WAF and origin security.

**Cost Warning:** Azure Front Door, CDN, and Traffic Manager pricing depends on the service tier, traffic, requests, and configuration. Check current pricing before creating resources.

## Conclusion

Azure Front Door, CDN, and Traffic Manager help improve global application performance and availability.

A DevOps Engineer should understand global routing, caching, DNS-based load balancing, health probes, failover, and WAF.
