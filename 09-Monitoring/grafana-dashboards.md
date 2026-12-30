# Grafana Dashboards and Visualization

## 1. Introduction

Grafana dashboards provide a visual representation of metrics, logs, and other operational data.

They help DevOps Engineers monitor infrastructure, applications, databases, and Kubernetes environments.

A dashboard combines multiple panels into a single monitoring interface.

## 2. What is a Grafana Dashboard?

A Grafana Dashboard is a collection of panels used to display monitoring information.

Examples of dashboard metrics:

- CPU utilization.
- Memory utilization.
- Disk usage.
- Network traffic.
- Application response time.
- HTTP request rate.
- Error rate.
- Kubernetes Pod health.

## 3. What is a Grafana Panel?

A panel is an individual visualization inside a dashboard.

Examples:

| Panel | Purpose |
|---|---|
| Time Series | Display metrics over time |
| Stat | Display a single value |
| Gauge | Display a value within a range |
| Bar Chart | Compare values |
| Table | Display structured data |
| Heatmap | Visualize distributions |
| Logs | Display log entries |

A dashboard can contain multiple panels.

## 4. Grafana Dashboard Architecture

```text
          Monitoring Data
                 |
                 v
          Data Source
          (Prometheus)
                 |
                 v
          Grafana Server
                 |
                 v
          Dashboard Query
                 |
                 v
            Grafana Panel
                 |
                 v
          Visualization
                 |
                 v
              Users
```

## 5. Create a Grafana Dashboard

Follow these steps:

1. Open the Grafana interface.
2. Navigate to Dashboards.
3. Select New Dashboard.
4. Select Add Visualization.
5. Choose a data source.
6. Enter a query.
7. Select a visualization type.
8. Configure panel settings.
9. Save the dashboard.

## 6. Connect Prometheus as a Data Source

Before creating dashboards, configure Prometheus as a Grafana data source.

Steps:

1. Open Grafana.
2. Navigate to Connections.
3. Open Data Sources.
4. Select Add data source.
5. Select Prometheus.
6. Enter the Prometheus server URL.
7. Configure authentication or TLS if required.
8. Save and test the connection.

Example Prometheus URL for a local Grafana and Prometheus installation:

```text
http://localhost:9090
```

Important: If Grafana runs inside a separate container, `localhost` refers to the Grafana container itself. Use a reachable Prometheus service name, hostname, or network address instead.

## 7. Create a CPU Usage Panel

Use this PromQL query:

```promql
100 * (1 - avg by (instance) (
  rate(node_cpu_seconds_total{mode="idle"}[5m])
))
```

This query calculates CPU utilization percentage for each monitored instance.

Recommended visualization:

- Time Series.
- Unit: Percent (0-100).
- Panel title: CPU Usage.
- Legend: Instance.

## 8. Create a Memory Usage Panel

Use this query:

```promql
100 * (
  1 -
  node_memory_MemAvailable_bytes
  /
  node_memory_MemTotal_bytes
)
```

Recommended visualization:

- Gauge.
- Unit: Percent (0-100).
- Panel title: Memory Usage.

## 9. Create a Disk Usage Panel

Use this query:

```promql
100 * (
  1 -
  node_filesystem_avail_bytes{fstype!~"tmpfs|overlay"}
  /
  node_filesystem_size_bytes{fstype!~"tmpfs|overlay"}
)
```

Recommended visualization:

- Gauge or Time Series.
- Unit: Percent (0-100).
- Panel title: Disk Usage.

For production dashboards, filter out unwanted filesystems and mount points based on the environment.

## 10. Create a Network Traffic Panel

Received traffic:

```promql
rate(node_network_receive_bytes_total[5m])
```

Transmitted traffic:

```promql
rate(node_network_transmit_bytes_total[5m])
```

Recommended visualization:

- Time Series.
- Unit: Bytes per second.
- Panel title: Network Traffic.

## 11. Create an Application Request Rate Panel

Example query:

```promql
sum(rate(http_requests_total[5m]))
```

This calculates the total HTTP request rate across matching application series.

Recommended visualization:

- Time Series.
- Unit: Requests per second.
- Panel title: HTTP Request Rate.

The application must expose the `http_requests_total` metric for this query to return data.

## 12. Create an Error Rate Panel

Example query:

```promql
sum(rate(http_requests_total{status=~"5.."}[5m]))
```

This calculates the HTTP 5xx error rate.

Recommended visualization:

- Time Series.
- Panel title: HTTP 5xx Error Rate.
- Unit: Requests per second.

## 13. What are Dashboard Variables?

Dashboard variables are dynamic values used to make dashboards reusable.

For example, a dashboard variable can allow users to select:

- Server.
- Application.
- Kubernetes namespace.
- Environment.
- Monitoring job.

Instead of creating separate dashboards for each server, a variable can filter the same dashboard.

## 14. Create a Dashboard Variable

Example: Create an `instance` variable.

Steps:

1. Open dashboard settings.
2. Navigate to Variables.
3. Select Add variable.
4. Set the variable name to `instance`.
5. Select Query as the variable type.
6. Select Prometheus as the data source.
7. Enter a suitable query.

Example query:

```promql
label_values(up, instance)
```

Note: `label_values()` is a Grafana variable-query helper, not a standalone PromQL function.

Use the variable inside a panel query:

```promql
up{instance="$instance"}
```

## 15. Dashboard Templates

Dashboard templates use variables to create reusable monitoring dashboards.

Examples:

- Linux server dashboard.
- Kubernetes cluster dashboard.
- Docker monitoring dashboard.
- Application monitoring dashboard.
- Azure infrastructure dashboard.

Templates reduce repeated dashboard configuration.

## 16. Dashboard Time Range

Grafana dashboards support time-range selection.

Examples:

- Last 5 minutes.
- Last 15 minutes.
- Last 1 hour.
- Last 24 hours.
- Last 7 days.
- Custom time range.

Time-range selection helps engineers investigate incidents and compare historical performance.

## 17. Dashboard Refresh Interval

Grafana supports automatic dashboard refresh.

Examples:

- 5 seconds.
- 10 seconds.
- 30 seconds.
- 1 minute.
- 5 minutes.

Choose a refresh interval based on operational requirements and data-source capacity. Very frequent refreshes can increase query load.

## 18. Import and Export Dashboards

Grafana supports dashboard import and export.

### Export

1. Open the dashboard.
2. Open Dashboard settings or the dashboard menu.
3. Select Export.
4. Export the dashboard JSON.

### Import

1. Navigate to Dashboards.
2. Select New.
3. Select Import.
4. Upload a dashboard JSON file or provide a dashboard identifier.
5. Select the appropriate data source.
6. Import the dashboard.

Review imported dashboards before using them, especially when they come from external sources.

## 19. Dashboard Provisioning

Dashboard provisioning allows teams to manage dashboards using configuration files.

It is useful for:

- Automated dashboard deployment.
- Version control.
- Consistent environments.
- Infrastructure as Code workflows.
- Repeatable monitoring setups.

Example provisioning configuration:

```yaml
apiVersion: 1

providers:
  - name: "DevOps Dashboards"
    orgId: 1
    folder: "DevOps"
    type: file
    disableDeletion: false
    editable: true
    options:
      path: /var/lib/grafana/dashboards
```

Provisioning configuration is typically stored in Grafana's provisioning directory.

## 20. Dashboard Permissions

Grafana supports access control for dashboards and folders.

Common roles:

| Role | Permission |
|---|---|
| Viewer | View dashboards |
| Editor | Create and edit dashboards |
| Admin | Manage administrative settings |

Use appropriate permissions to protect production monitoring dashboards.

## 21. Grafana Dashboard Best Practices

- Use clear dashboard names.
- Group related panels.
- Display important metrics first.
- Use meaningful units.
- Avoid unnecessary visualizations.
- Use variables for reusable dashboards.
- Set suitable time ranges.
- Avoid excessively frequent refresh intervals.
- Use appropriate access controls.
- Store important dashboard definitions in version control.
- Review imported dashboard queries.
- Avoid exposing sensitive information in dashboard panels.

## 22. Common Dashboard Problems

| Problem | Possible Cause |
|---|---|
| No data | Missing metrics or incorrect query |
| Dashboard loads slowly | Expensive queries |
| Incorrect values | Wrong units or calculations |
| Variable is empty | Incorrect variable query |
| Data source error | Connection or authentication issue |
| Panel displays wrong format | Incorrect visualization settings |

## 23. Interview Questions

**Q1. What is a Grafana dashboard?**

A Grafana dashboard is a collection of panels used to visualize monitoring data.

**Q2. What is a panel?**

A panel is an individual visualization inside a dashboard.

**Q3. What is a dashboard variable?**

A variable is a dynamic value used to filter and customize dashboard queries.

**Q4. What is a dashboard template?**

A dashboard template is a reusable dashboard that can work with different values and environments.

**Q5. How do you create a CPU dashboard?**

Connect Prometheus, write a CPU utilization PromQL query, and display the result using a suitable panel.

**Q6. What is dashboard provisioning?**

It is a method of managing and deploying dashboards through configuration files.

**Q7. Can Grafana dashboards be exported?**

Yes. Dashboards can be exported as JSON.

**Q8. Why are dashboard variables useful?**

They make dashboards reusable and allow users to filter data dynamically.

**Q9. What is the purpose of a dashboard refresh interval?**

It controls how frequently Grafana refreshes dashboard data.

**Q10. How do you troubleshoot a panel showing no data?**

Check the data source, query, time range, metric availability, and labels.

## 24. Conclusion

Grafana dashboards help DevOps Engineers visualize infrastructure and application performance.

By using panels, PromQL queries, variables, and dashboard provisioning, teams can build reusable and effective monitoring solutions.

A well-designed dashboard helps identify operational problems and improves incident response.
