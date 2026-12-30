# Prometheus and Grafana Integration

## 1. Introduction

Prometheus and Grafana are widely used together for infrastructure and application monitoring.

- Prometheus collects and stores metrics.
- Grafana queries and visualizes metrics.
- DevOps Engineers use both tools to monitor systems and troubleshoot issues.

## 2. Prometheus and Grafana Architecture

```text
       Linux Server / Application
                  |
                  v
             Exporters
                  |
                  v
              Prometheus
           (Metrics Storage)
                  |
                  v
              Grafana
           (Visualization)
                  |
                  v
             Dashboards
                  |
                  v
             DevOps Team
```

## 3. Responsibilities of Each Tool

| Feature | Prometheus | Grafana |
|---|---|---|
| Metrics collection | Yes | No, not generally |
| Metrics storage | Yes | No, not generally |
| Query language | PromQL | Uses data-source queries |
| Visualization | Basic | Advanced |
| Dashboards | No native dashboard platform like Grafana | Yes |
| Alerting | Prometheus rules and Alertmanager | Grafana Alerting |

## 4. Prerequisites

Before integration, ensure:

- Prometheus is installed and running.
- Grafana is installed and running.
- Prometheus is scraping metrics successfully.
- Grafana can reach the Prometheus server.
- Required ports and firewall rules allow communication.

Default ports:

| Service | Default Port |
|---|---:|
| Prometheus | 9090 |
| Grafana | 3000 |
| Node Exporter | 9100 |

## 5. Verify Prometheus

Open the Prometheus interface:

```text
http://localhost:9090
```

Check the following:

1. Open Status.
2. Select Targets.
3. Verify that monitoring targets are UP.
4. Open Graph.
5. Execute a test query.

Example:

```promql
up
```

A value of `1` indicates that the target is currently reachable by Prometheus.

## 6. Verify Grafana

Open the Grafana interface:

```text
http://localhost:3000
```

Log in using the configured credentials.

For a new installation, complete the initial setup and change any default credentials.

## 7. Add Prometheus as a Grafana Data Source

Follow these steps:

1. Open Grafana.
2. Navigate to Connections.
3. Open Data Sources.
4. Select Add data source.
5. Choose Prometheus.
6. Enter the Prometheus server URL.
7. Configure authentication or TLS if required.
8. Select Save and test.

Example URL for services running on the same host:

```text
http://localhost:9090
```

Important:

If Grafana runs inside a Docker container and Prometheus runs in another container, `localhost` points to the Grafana container.

Use the Prometheus container or service name when both services share a Docker network.

Example:

```text
http://prometheus:9090
```

## 8. Test the Integration

After configuring the data source:

1. Open Grafana.
2. Navigate to Explore.
3. Select Prometheus.
4. Enter the following query:

```promql
up
```

5. Execute the query.
6. Verify that metric values appear.

If data appears successfully, Grafana can query Prometheus.

## 9. Create a CPU Monitoring Dashboard

Example PromQL query:

```promql
100 * (
  1 - avg by (instance) (
    rate(node_cpu_seconds_total{mode="idle"}[5m])
  )
)
```

Recommended panel configuration:

- Panel title: CPU Utilization.
- Visualization: Time Series.
- Unit: Percent (0-100).
- Data source: Prometheus.

The Node Exporter must be installed and configured for this metric to be available.

## 10. Create a Memory Monitoring Dashboard

Example query:

```promql
100 * (
  1 -
  node_memory_MemAvailable_bytes
  /
  node_memory_MemTotal_bytes
)
```

Recommended panel configuration:

- Panel title: Memory Utilization.
- Visualization: Gauge.
- Unit: Percent (0-100).

## 11. Create a Disk Monitoring Dashboard

Example query:

```promql
100 * (
  1 -
  node_filesystem_avail_bytes{fstype!~"tmpfs|overlay"}
  /
  node_filesystem_size_bytes{fstype!~"tmpfs|overlay"}
)
```

Recommended panel configuration:

- Panel title: Disk Utilization.
- Visualization: Gauge.
- Unit: Percent (0-100).

Filter unwanted mount points and filesystems according to your environment.

## 12. Create an Application Monitoring Dashboard

Example request-rate query:

```promql
sum(rate(http_requests_total[5m]))
```

Example error-rate query:

```promql
sum(rate(http_requests_total{status=~"5.."}[5m]))
```

These queries require the application to expose the corresponding metrics.

Recommended panels:

- HTTP Request Rate.
- HTTP 5xx Error Rate.
- Application Response Time.
- Application Availability.

## 13. Create a Reusable Dashboard

Use Grafana variables to make dashboards reusable.

Example variable:

```text
Name: instance
Type: Query
Data Source: Prometheus
```

Example variable query:

```promql
label_values(up, instance)
```

Use the variable in a panel:

```promql
up{instance="$instance"}
```

This allows users to select different monitoring instances without creating separate dashboards.

Note: `label_values()` is a Grafana variable-query helper, not a standalone PromQL function.

## 14. Prometheus Alerting and Grafana Visualization

Prometheus supports alert rules that evaluate metric conditions.

Example alert rule:

```yaml
groups:
  - name: server-alerts
    rules:
      - alert: HighCPUUsage
        expr: 100 * (
          1 - avg by (instance) (
            rate(node_cpu_seconds_total{mode="idle"}[5m])
          )
        ) > 80
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "High CPU usage detected"
          description: "CPU usage has remained above 80% for 5 minutes."
```

Prometheus evaluates the alert rule.

Alertmanager can handle notification routing, grouping, and silencing for Prometheus alerts.

Grafana can also create and manage its own alert rules.

These are separate alerting capabilities and should be configured according to the monitoring architecture.

## 15. Common Integration Problems

| Problem | Possible Cause | Solution |
|---|---|---|
| Data source connection failed | Incorrect URL | Verify the Prometheus URL |
| No data in Grafana | Metrics unavailable | Check Prometheus targets |
| Connection refused | Service is stopped or unreachable | Check service status and network |
| Dashboard loads slowly | Expensive queries | Optimize PromQL queries |
| Missing CPU metrics | Node Exporter unavailable | Verify Node Exporter |
| Authentication error | Incorrect credentials or configuration | Verify authentication settings |
| Timeout | Network or query performance issue | Check connectivity and query load |

## 16. Troubleshooting Commands

Check Prometheus service:

```bash
sudo systemctl status prometheus
```

Check Grafana service:

```bash
sudo systemctl status grafana-server
```

Check listening ports:

```bash
sudo ss -tulpn
```

Check Prometheus endpoint:

```bash
curl http://localhost:9090/-/ready
```

Check Grafana endpoint:

```bash
curl http://localhost:3000/api/health
```

Check Prometheus targets through its API:

```bash
curl http://localhost:9090/api/v1/targets
```

These commands assume both services are installed on the same Linux host. Adjust addresses and service names for containerized or remote deployments.

## 17. Production Best Practices

- Use secure communication with HTTPS and TLS.
- Protect Grafana and Prometheus endpoints.
- Avoid exposing monitoring services publicly.
- Use authentication and appropriate access controls.
- Monitor Prometheus storage capacity.
- Configure retention according to requirements.
- Optimize expensive PromQL queries.
- Use dashboard variables for reusable dashboards.
- Configure alert routing and notification policies.
- Back up important Grafana dashboards and configuration.
- Monitor the health of the monitoring system itself.
- Use network restrictions and firewall rules.

## 18. Interview Questions

**Q1. Why do we integrate Prometheus with Grafana?**

Prometheus collects and stores metrics, while Grafana visualizes them through dashboards.

**Q2. Which port does Prometheus use by default?**

9090.

**Q3. Which port does Grafana use by default?**

3000.

**Q4. How do you connect Prometheus to Grafana?**

Add Prometheus as a data source in Grafana and configure its reachable server URL.

**Q5. How do you verify the integration?**

Execute the `up` query in Grafana Explore using the Prometheus data source.

**Q6. Does Grafana collect metrics directly from Node Exporter?**

Not in the usual Prometheus architecture. Prometheus scrapes Node Exporter, and Grafana queries Prometheus.

**Q7. What happens if Prometheus is unavailable?**

Grafana may be unable to retrieve metrics from that data source.

**Q8. Can Grafana use multiple data sources?**

Yes. Grafana supports multiple data sources, including Prometheus, Loki, and other supported systems.

**Q9. What is the difference between Prometheus Alertmanager and Grafana Alerting?**

Prometheus Alertmanager handles notifications for Prometheus alerts. Grafana Alerting provides a separate alert-rule and notification-management system.

**Q10. How do you troubleshoot a Grafana dashboard showing no data?**

Check the data source, Prometheus targets, query syntax, metric availability, labels, and selected time range.

## 19. Conclusion

Prometheus and Grafana provide a powerful monitoring solution.

Prometheus collects and stores metrics, while Grafana helps engineers visualize and analyze them.

Together, they help DevOps teams monitor infrastructure, applications, and production environments.
