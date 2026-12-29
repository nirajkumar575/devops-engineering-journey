# Uptime Monitoring and Health Checks

## 1. What is Uptime Monitoring?

Uptime Monitoring is the process of continuously checking whether a website, application, API, or server is available.

It helps DevOps Engineers detect service outages and availability problems.

## 2. Why is Uptime Monitoring Important?

Uptime monitoring helps to:

1. Detect website downtime.
2. Monitor API availability.
3. Identify server failures.
4. Reduce service interruptions.
5. Notify teams about outages.
6. Improve application reliability.

## 3. What is Uptime?

Uptime is the amount of time a system remains operational and available.

Example:

If an application is available for 99.9% of a month, its availability is 99.9%.

## 4. What is Downtime?

Downtime is the period when a service is unavailable or unable to perform its intended function.

Common causes:

- Server failure.
- Network problems.
- Application crashes.
- Database failures.
- Configuration errors.
- Deployment issues.

## 5. Availability Calculation

Availability can be calculated as:

```text
Availability (%) =
(Uptime / Total Time) * 100
```

Example:

Total time = 100 hours

Downtime = 2 hours

Uptime = 98 hours

Availability:

```text
(98 / 100) * 100 = 98%
```

## 6. What is a Health Check?

A Health Check is a test that determines whether an application or service is functioning correctly.

Common health check types:

### Liveness Check

Checks whether an application is still running.

If a Kubernetes liveness probe fails repeatedly, Kubernetes can restart the container.

### Readiness Check

Checks whether an application is ready to receive traffic.

An unready Pod is removed from the endpoints used by Services until it becomes ready again.

### Startup Check

Checks whether an application has completed its startup process.

Startup probes are useful for applications that take a long time to initialize.

## 7. Types of Uptime Monitoring

### HTTP Monitoring

Checks whether a website or API endpoint responds successfully.

### TCP Monitoring

Checks whether a TCP port is reachable.

### Ping Monitoring

Checks network reachability using ICMP echo requests.

### Synthetic Monitoring

Simulates user interactions or requests to test application availability and behavior.

## 8. Important Uptime Monitoring Tools

| Tool | Purpose |
|---|---|
| Prometheus | Metrics monitoring |
| Blackbox Exporter | Endpoint and network probing |
| Grafana | Dashboards and alerting |
| Azure Monitor | Azure resource and application monitoring |
| Uptime Kuma | Self-hosted uptime monitoring |

## 9. Prometheus Blackbox Exporter

Blackbox Exporter is a Prometheus exporter used to probe endpoints over supported protocols.

It can monitor:

- HTTP and HTTPS endpoints.
- TCP services.
- DNS queries.
- ICMP reachability.

Example Prometheus query:

```promql
probe_success
```

This metric indicates whether the most recent probe succeeded.

A value of `1` means success, while `0` means failure.

## 10. Uptime Monitoring Architecture

```text
Website / API
      |
      v
Blackbox Exporter
      |
      v
Prometheus
      |
      v
Alert Rules
      |
      v
Alertmanager
      |
      v
Email / Notification
```

## 11. Example Application Health Endpoint

An ASP.NET Core application can expose a health endpoint using health checks.

Example:

```csharp
var builder = WebApplication.CreateBuilder(args);

builder.Services.AddHealthChecks();

var app = builder.Build();

app.MapHealthChecks("/health");

app.Run();
```

The endpoint can be checked using:

```bash
curl http://localhost:5000/health
```

The actual port depends on the application's configuration.

## 12. Uptime Monitoring Best Practices

1. Monitor critical application endpoints.
2. Configure suitable check intervals.
3. Monitor from appropriate network locations.
4. Configure alerts for outages.
5. Monitor dependencies such as databases.
6. Avoid excessive false alerts.
7. Track availability over time.
8. Test recovery and notification procedures.

## 13. Interview Questions

**Q1. What is Uptime Monitoring?**

It is the process of checking whether an application, website, or server is available.

**Q2. What is Downtime?**

Downtime is the period during which a service is unavailable.

**Q3. What is a Health Check?**

A health check determines whether an application or service is functioning correctly.

**Q4. What is the difference between Liveness and Readiness?**

Liveness checks whether an application is running. Readiness checks whether it is ready to receive traffic.

**Q5. What is a Startup Probe?**

A startup probe checks whether an application has completed its startup process.

**Q6. What is Blackbox Exporter?**

It is a Prometheus exporter that probes endpoints using HTTP, HTTPS, TCP, DNS, and ICMP.

**Q7. How do you calculate Availability?**

Availability = (Uptime / Total Time) × 100.

## 14. Practical Lab (For Future Practice)

1. Deploy a sample web application.
2. Create a health endpoint.
3. Check the endpoint using curl.
4. Install Blackbox Exporter.
5. Configure an HTTP probe.
6. Connect Blackbox Exporter to Prometheus.
7. Visualize uptime in Grafana.
8. Configure an alert for endpoint failure.
9. Test the alert by stopping the application.

## Conclusion

Uptime Monitoring and Health Checks are essential for maintaining reliable applications. They help DevOps Engineers detect failures, monitor availability, and respond to production incidents.
