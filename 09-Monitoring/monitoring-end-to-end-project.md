# End-to-End DevOps Monitoring Project

## 1. Project Overview

This project demonstrates how to design and implement a monitoring solution for a modern application environment.

The goal is to monitor application health, infrastructure metrics, service availability, and operational failures.

The project combines open-source monitoring tools with Azure monitoring services.

### Project Objectives

- Monitor application availability.
- Collect infrastructure metrics.
- Visualize metrics using Grafana.
- Configure alerts using Alertmanager.
- Monitor application performance.
- Centralize logs.
- Investigate production issues.
- Integrate monitoring into CI/CD.

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| Linux | Monitoring environment |
| Docker | Containerization |
| Prometheus | Metrics collection |
| Node Exporter | Linux system metrics |
| Grafana | Dashboards and visualization |
| Alertmanager | Alert management |
| Grafana Loki | Log aggregation |
| Azure Monitor | Azure infrastructure monitoring |
| Application Insights | Application performance monitoring |
| GitHub Actions | CI/CD automation |

## 3. Project Architecture

```text
                 Developer
                     |
                     v
                GitHub Repo
                     |
                     v
               GitHub Actions
                     |
                Build and Test
                     |
                     v
              Application Deploy
                     |
          +----------+----------+
          |                     |
          v                     v
      Application          Linux Server
          |                     |
          v                     v
    Application Metrics     Node Exporter
          |                     |
          +----------+----------+
                     |
                     v
                 Prometheus
                     |
              +------+------+
              |             |
              v             v
           Grafana      Alertmanager
              |             |
              v             v
         Dashboards      Notifications

       Application Logs
              |
              v
          Grafana Loki

       Azure Resources
              |
              v
          Azure Monitor
              |
        +-----+------+
        |            |
        v            v
   Log Analytics  Application
                  Insights
```

## 4. Project Repository Structure

Create the following repository structure:

```text
devops-monitoring-project/
│
├── application/
│   ├── src/
│   └── Dockerfile
│
├── prometheus/
│   ├── prometheus.yml
│   └── alert-rules.yml
│
├── alertmanager/
│   └── alertmanager.yml
│
├── grafana/
│   └── provisioning/
│
├── loki/
│   └── loki-config.yml
│
├── scripts/
│   ├── health-check.sh
│   └── deployment-check.sh
│
├── .github/
│   └── workflows/
│       └── monitoring-ci.yml
│
├── docker-compose.yml
└── README.md
```

## 5. Application Health Endpoint

The application should expose a health endpoint.

For an ASP.NET Core application:

```csharp
var builder = WebApplication.CreateBuilder(args);

builder.Services.AddHealthChecks();

var app = builder.Build();

app.MapHealthChecks("/health");

app.MapGet("/", () => "Monitoring Project Application");

app.Run();
```

The health endpoint can be used by deployment pipelines and monitoring systems.

For production, distinguish liveness and readiness checks and include dependency checks where required.

## 6. Prometheus Configuration

Create:

`prometheus/prometheus.yml`

Example configuration:

```yaml
global:
  scrape_interval: 15s
  evaluation_interval: 15s

scrape_configs:
  - job_name: prometheus
    static_configs:
      - targets:
          - prometheus:9090

  - job_name: node-exporter
    static_configs:
      - targets:
          - node-exporter:9100

  - job_name: application
    metrics_path: /metrics
    static_configs:
      - targets:
          - application:8080
```

The application target requires a compatible Prometheus metrics endpoint. A health endpoint alone does not automatically expose Prometheus metrics.

## 7. Prometheus Alert Rules

Create:

`prometheus/alert-rules.yml`

Example:

```yaml
groups:
  - name: infrastructure-alerts
    rules:
      - alert: InstanceDown
        expr: up == 0
        for: 1m
        labels:
          severity: critical
        annotations:
          summary: "Monitoring target is down"

      - alert: HighCPUUsage
        expr: |
          100 * (1 - avg by (instance) (
            rate(node_cpu_seconds_total{mode="idle"}[5m])
          )) > 80
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "High CPU utilization detected"
```

These rules identify unavailable scrape targets and sustained high CPU utilization.

## 8. Alertmanager Configuration

Create:

`alertmanager/alertmanager.yml`

Example:

```yaml
global:
  resolve_timeout: 5m

route:
  receiver: default-receiver
  group_by:
    - alertname
  group_wait: 30s
  group_interval: 5m
  repeat_interval: 4h

receivers:
  - name: default-receiver
```

This is a basic routing configuration. Configure an actual notification integration before expecting email or messaging notifications.

Store notification credentials securely.

## 9. Docker Compose Configuration

Create:

`docker-compose.yml`

Example:

```yaml
services:

  prometheus:
    image: prom/prometheus:latest
    ports:
      - "9090:9090"
    volumes:
      - ./prometheus:/etc/prometheus
    command:
      - --config.file=/etc/prometheus/prometheus.yml
    networks:
      - monitoring

  node-exporter:
    image: prom/node-exporter:latest
    ports:
      - "9100:9100"
    networks:
      - monitoring

  grafana:
    image: grafana/grafana:latest
    ports:
      - "3000:3000"
    networks:
      - monitoring

  alertmanager:
    image: prom/alertmanager:latest
    ports:
      - "9093:9093"
    volumes:
      - ./alertmanager:/etc/alertmanager
    command:
      - --config.file=/etc/alertmanager/alertmanager.yml
    networks:
      - monitoring

networks:
  monitoring:
    driver: bridge
```

This is a learning-oriented example. Add persistent volumes, pinned image versions, health checks, and production security controls before production use.

## 10. Start the Monitoring Stack

Run:

```bash
docker compose up -d
```

Check running containers:

```bash
docker compose ps
```

Check logs:

```bash
docker compose logs
```

Stop the monitoring stack:

```bash
docker compose down
```

Do not run this locally until the Docker environment is supported by your machine. Use a suitable cloud or online environment for practice if local resources are insufficient.

## 11. Access Monitoring Tools

| Tool | URL |
|---|---|
| Prometheus | http://localhost:9090 |
| Grafana | http://localhost:3000 |
| Alertmanager | http://localhost:9093 |

Node Exporter metrics endpoint:

```text
http://localhost:9100/metrics
```

Change `localhost` when accessing services from another machine.

Never expose these management interfaces publicly without authentication and appropriate network security.

## 12. Configure Grafana Dashboard

Steps:

1. Open Grafana.
2. Sign in.
3. Add a Prometheus data source.
4. Configure the Prometheus URL.
5. Test the data source.
6. Create a dashboard.
7. Add CPU utilization panels.
8. Add memory utilization panels.
9. Add target availability panels.
10. Save the dashboard.

Example PromQL for CPU utilization:

```promql
100 * (1 - avg by (instance) (
  rate(node_cpu_seconds_total{mode="idle"}[5m])
))
```

Memory utilization:

```promql
100 * (1 -
  node_memory_MemAvailable_bytes /
  node_memory_MemTotal_bytes
)
```

Target availability:

```promql
up
```

## 13. Configure Application Monitoring

Integrate application telemetry using OpenTelemetry and Azure Monitor Application Insights.

For ASP.NET Core, install:

```bash
dotnet add package Azure.Monitor.OpenTelemetry.AspNetCore
```

Configure in `Program.cs`:

```csharp
builder.Services.AddOpenTelemetry()
    .UseAzureMonitor();
```

Configure the connection string using:

```text
APPLICATIONINSIGHTS_CONNECTION_STRING
```

Store configuration securely in the application environment or secret management service.

## 14. Configure Azure Monitor

Create or use an existing Log Analytics Workspace.

Configure supported diagnostic settings for the Azure resources you want to monitor.

For virtual machines, use Azure Monitor Agent and Data Collection Rules where appropriate.

For application monitoring:

1. Create an Application Insights resource.
2. Configure application instrumentation.
3. Verify telemetry ingestion.
4. Open Live Metrics.
5. Review Failures.
6. Analyze Performance.
7. Query telemetry using KQL.

## 15. Useful Monitoring Queries

### Prometheus

Check targets:

```promql
up
```

CPU utilization:

```promql
100 * (1 - avg by (instance) (
  rate(node_cpu_seconds_total{mode="idle"}[5m])
))
```

Memory utilization:

```promql
100 * (1 -
  node_memory_MemAvailable_bytes /
  node_memory_MemTotal_bytes
)
```

### Application Insights

Failed requests:

```kql
requests
| where success == false
| project timestamp, name, resultCode, duration
| sort by timestamp desc
```

Exceptions:

```kql
exceptions
| project timestamp, type, outerMessage
| sort by timestamp desc
```

## 16. CI/CD Integration

Create:

`.github/workflows/monitoring-ci.yml`

Example:

```yaml
name: Application Health Validation

on:
  workflow_dispatch:

jobs:
  health-check:
    runs-on: ubuntu-latest

    steps:
      - name: Check Application Health
        env:
          APP_URL: ${{ vars.APP_HEALTH_URL }}
        run: |
          if [ -z "$APP_URL" ]; then
            echo "APP_HEALTH_URL is not configured."
            exit 1
          fi

          curl --fail --silent --show-error \
            "$APP_URL"
```

Configure the repository variable `APP_HEALTH_URL` with the actual health endpoint.

This workflow validates application availability. A complete production pipeline should also build, test, deploy, and perform post-deployment verification.

## 17. Testing Monitoring Alerts

Test monitoring behavior using controlled test conditions.

Examples:

- Stop a test exporter.
- Make a test application endpoint unavailable.
- Generate controlled application exceptions.
- Simulate high resource usage in a disposable environment.

Verify:

1. Prometheus detects the target failure.
2. The alert rule enters the firing state.
3. Alertmanager receives the alert.
4. Grafana displays the relevant metrics.
5. Logs provide diagnostic information.
6. The service recovers after the test.

Do not deliberately create outages or excessive load in production.

## 18. Troubleshooting

| Problem | Possible Cause | Solution |
|---|---|---|
| Prometheus target down | Exporter unavailable | Check exporter and network |
| Grafana no data | Data source issue | Test Prometheus connection |
| Alert not firing | Incorrect expression | Validate alert rule |
| No notifications | Receiver not configured | Configure notification integration |
| Application telemetry missing | Instrumentation issue | Verify OpenTelemetry configuration |
| High monitoring resource usage | Excessive data collection | Review scrape intervals and telemetry volume |
| Container unavailable | Configuration or runtime failure | Inspect container logs |

## 19. Production Security Best Practices

- Use pinned container image versions.
- Avoid default credentials.
- Enable authentication.
- Restrict network access.
- Store secrets securely.
- Use HTTPS where appropriate.
- Configure persistent storage.
- Apply least-privilege access.
- Monitor monitoring-system health.
- Review data retention.
- Avoid exposing sensitive telemetry.
- Keep monitoring components updated.

## 20. Project Deliverables

After completing this project, the repository should contain:

- Monitoring architecture diagram.
- Prometheus configuration.
- Alert rules.
- Alertmanager configuration.
- Grafana dashboard.
- Application health endpoint.
- Azure Monitor integration notes.
- Application Insights integration.
- CI/CD health validation workflow.
- Troubleshooting documentation.
- Project README.

## 21. Interview Questions

**Q1. What is the purpose of this monitoring project?**

To monitor application health, infrastructure metrics, logs, and failures using multiple observability tools.

**Q2. What is Prometheus used for?**

It collects and queries time-series metrics.

**Q3. What is Node Exporter?**

It exposes Linux system metrics for Prometheus.

**Q4. What is Grafana used for?**

It visualizes monitoring data through dashboards.

**Q5. What is Alertmanager?**

It handles Prometheus alerts, including grouping, routing, and notification integrations.

**Q6. Why use Azure Monitor?**

It provides monitoring capabilities for Azure infrastructure and services.

**Q7. What is Application Insights?**

It provides application performance monitoring and telemetry analysis.

**Q8. Why integrate monitoring with CI/CD?**

It helps validate releases and detect deployment-related problems.

**Q9. What is a health endpoint?**

It is an application endpoint used to report application health.

**Q10. How do you troubleshoot a production issue?**

Correlate metrics, logs, traces, deployment information, and infrastructure health to identify the root cause.

## 22. Conclusion

This end-to-end project demonstrates how monitoring tools work together in a DevOps environment.

Prometheus collects metrics, Grafana visualizes them, Alertmanager manages alerts, Loki aggregates logs, and Azure Monitor provides cloud and application observability.

Integrating monitoring into CI/CD helps teams detect failures early and maintain reliable production applications.
