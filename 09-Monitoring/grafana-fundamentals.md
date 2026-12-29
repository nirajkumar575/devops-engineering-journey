# Grafana Fundamentals

## 1. What is Grafana?

Grafana is an open-source observability and visualization platform.

It helps DevOps Engineers visualize metrics, logs, and traces through dashboards.

Grafana can connect to multiple data sources, including:

- Prometheus
- Loki
- Elasticsearch
- InfluxDB
- Cloud monitoring services

## 2. Why Do We Use Grafana?

Grafana helps to:

1. Monitor server performance.
2. Visualize CPU and memory usage.
3. Monitor Kubernetes clusters.
4. Create custom dashboards.
5. Analyze application performance.
6. View logs from supported data sources.
7. Configure alert rules.

## 3. How Grafana Works

Grafana queries data sources and displays the returned information through visualizations.

Architecture:

```text
Linux Server / Kubernetes
           |
           v
       Prometheus
           |
           v
         Grafana
           |
     +-----+------+
     |            |
   Graphs       Tables
     |            |
     +-----+------+
           |
        Dashboard
```

Grafana does not normally collect infrastructure metrics itself. It reads data from configured data sources.

## 4. Important Grafana Concepts

### Data Sources

A data source provides information that Grafana can query.

Examples:
- Prometheus
- Loki
- Elasticsearch

### Dashboards

A dashboard is a collection of visualizations used to monitor systems.

### Panels

A panel is an individual visualization inside a dashboard.

Examples:
- CPU usage graph.
- Memory usage graph.
- Request count.
- Application response time.

### Queries

Queries retrieve data from a configured data source.

For Prometheus, Grafana uses PromQL.

### Alerts

Grafana Alerting evaluates configured alert rules and can send notifications through supported contact points.

## 5. Common Grafana Visualizations

| Visualization | Purpose |
|---|---|
| Time Series | Display metrics over time |
| Stat | Show a single important value |
| Gauge | Display a value against a range |
| Bar Chart | Compare values |
| Table | Display structured information |
| Pie Chart | Show proportions |

## 6. Grafana and Prometheus Integration

Prometheus is commonly used as a metrics data source for Grafana.

Steps:

1. Install Grafana.
2. Open the Grafana web interface.
3. Sign in with an authorized account.
4. Navigate to Connections or Data Sources.
5. Add Prometheus.
6. Enter the Prometheus server URL.
7. Save and test the connection.
8. Create a dashboard.
9. Add panels using PromQL queries.

Example PromQL query:

```promql
rate(process_cpu_seconds_total[5m])
```

This calculates the per-second average rate of increase of the CPU time counter over the previous five minutes.

## 7. Important Grafana Ports

| Service | Default Port |
|---|---:|
| Grafana | 3000 |
| Prometheus | 9090 |

Default ports can be changed through configuration.

## 8. Grafana Dashboard Examples

A DevOps Engineer can create dashboards for:

### Linux Server Monitoring

- CPU usage
- Memory usage
- Disk utilization
- Network traffic
- System uptime

### Kubernetes Monitoring

- Node health
- Pod status
- CPU usage by Pod
- Memory usage by Pod
- Container restarts

### Application Monitoring

- HTTP request count
- Error rate
- Response time
- Active users
- Application availability

## 9. Grafana Alerting

Grafana supports alert rules that evaluate queries and generate alerts when defined conditions are met.

Examples:

- CPU usage exceeds 80%.
- Memory usage exceeds 90%.
- Application error rate increases.
- Service availability drops.

Alerts can be routed to supported notification channels through contact points and notification policies.

## 10. Grafana Best Practices

1. Create dashboards with clear names.
2. Use meaningful panel titles.
3. Avoid unnecessary visualizations.
4. Set suitable dashboard time ranges.
5. Configure appropriate alert rules.
6. Restrict dashboard access using permissions.
7. Secure data source credentials.
8. Use reusable dashboards for similar environments.

## 11. Interview Questions

**Q1. What is Grafana?**

Grafana is an observability and visualization platform used to create dashboards from different data sources.

**Q2. What is a Grafana Dashboard?**

A dashboard is a collection of panels that display monitoring information.

**Q3. What is a Data Source?**

A data source is an external system that provides data to Grafana.

**Q4. Can Grafana work with Prometheus?**

Yes. Prometheus can be configured as a Grafana data source.

**Q5. What is a Grafana Panel?**

A panel is an individual visualization inside a dashboard.

**Q6. What is the default Grafana port?**

The default Grafana web interface port is 3000.

**Q7. Does Grafana replace Prometheus?**

No. Prometheus collects and stores metrics, while Grafana visualizes data from Prometheus and other data sources.

## 12. Practical Lab (For Future Practice)

1. Install Grafana in a test environment.
2. Open the Grafana interface.
3. Configure Prometheus as a data source.
4. Test the data source connection.
5. Create a dashboard.
6. Add a CPU usage panel.
7. Add a memory usage panel.
8. Create a sample alert rule.
9. Save the dashboard.

## Conclusion

Grafana is an important visualization tool for DevOps Engineers. Combined with Prometheus, it provides powerful monitoring dashboards for Linux servers, Kubernetes clusters, and applications.
