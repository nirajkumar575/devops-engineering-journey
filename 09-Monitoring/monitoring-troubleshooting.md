# Monitoring and Observability Troubleshooting

## 1. Introduction

Monitoring troubleshooting is the process of identifying and resolving problems in monitoring and observability systems.

DevOps Engineers use monitoring tools to detect infrastructure failures, application performance issues, missing telemetry, and alerting problems.

Common monitoring tools include:

- Prometheus
- Grafana
- Alertmanager
- Grafana Loki
- ELK Stack
- Azure Monitor
- Log Analytics
- Application Insights

## 2. Monitoring Troubleshooting Workflow

A systematic troubleshooting process helps identify root causes.

```text
       Monitoring Issue
              |
              v
      Identify the Problem
              |
              v
       Check Data Sources
              |
              v
       Review Logs and
           Metrics
              |
              v
       Check Configuration
              |
              v
       Identify Root Cause
              |
              v
       Apply Corrective Fix
              |
              v
       Verify Monitoring
          Recovery
```

## 3. Prometheus Troubleshooting

### Problem 1: Prometheus Target is DOWN

Possible causes:

- Exporter service is stopped.
- Incorrect target address.
- Network connectivity problem.
- Firewall blocking the exporter port.
- Exporter endpoint is unavailable.

Investigation:

Open Prometheus Targets:

```text
http://localhost:9090/targets
```

Check exporter connectivity:

```bash
curl http://localhost:9100/metrics
```

Check exporter service:

```bash
systemctl status prometheus-node-exporter
```

The service name can differ depending on the installation method.

Corrective actions:

- Start the exporter service.
- Correct the target address.
- Check firewall rules.
- Verify network connectivity.
- Review Prometheus configuration.

### Problem 2: Prometheus Shows No Metrics

Possible causes:

- Target is not scraped.
- Incorrect metric name.
- Exporter is unavailable.
- Incorrect scrape configuration.

Investigation:

Open Prometheus expression browser:

```text
http://localhost:9090/graph
```

Execute:

```promql
up
```

If the target is successfully scraped, its `up` value is generally `1`. A value of `0` indicates a scrape failure.

### Problem 3: Prometheus Configuration Error

Validate the configuration:

```bash
promtool check config prometheus.yml
```

Reload Prometheus after correcting the configuration using the configured reload mechanism.

Always validate configuration before applying changes.

## 4. Grafana Troubleshooting

### Problem 1: Grafana Dashboard Shows No Data

Possible causes:

- Prometheus data source is unavailable.
- Incorrect PromQL query.
- Incorrect dashboard time range.
- Metrics are not being collected.
- Data source permissions are insufficient.

Investigation:

1. Open Grafana.
2. Navigate to Connections or Data Sources.
3. Select the Prometheus data source.
4. Test the connection.
5. Open Explore.
6. Execute a basic query.

Example:

```promql
up
```

Corrective actions:

- Fix the data source URL.
- Verify Prometheus availability.
- Correct the query.
- Check the selected time range.

### Problem 2: Grafana Dashboard is Slow

Possible causes:

- Complex PromQL queries.
- Large time ranges.
- Too many dashboard panels.
- High-cardinality metrics.
- Slow data source responses.

Corrective actions:

- Optimize queries.
- Reduce unnecessary panels.
- Use suitable query intervals.
- Avoid unnecessary high-cardinality labels.
- Review Prometheus performance.

### Problem 3: Grafana Login Failure

Possible causes:

- Incorrect username or password.
- Authentication configuration issue.
- External identity provider problem.
- Account or permission restrictions.

Corrective actions:

- Verify credentials.
- Review authentication configuration.
- Check relevant Grafana logs.
- Verify user permissions.

## 5. Alertmanager Troubleshooting

### Problem 1: Alerts Are Not Received

Possible causes:

- Alert rule is not firing.
- Alertmanager is unavailable.
- Incorrect receiver configuration.
- Notification destination is invalid.
- Network connectivity problem.

Investigation:

Check alert rules in Prometheus:

```text
http://localhost:9090/alerts
```

Check Alertmanager:

```text
http://localhost:9093
```

Check service status:

```bash
systemctl status prometheus-alertmanager
```

Corrective actions:

- Verify alert expressions.
- Check Alertmanager configuration.
- Validate receiver settings.
- Verify notification connectivity.
- Review Alertmanager logs.

### Problem 2: Too Many Alerts

Possible causes:

- Incorrect thresholds.
- Missing grouping.
- Duplicate alert rules.
- Short evaluation windows.

Corrective actions:

- Review alert expressions.
- Configure grouping and inhibition.
- Remove duplicate rules.
- Tune thresholds.
- Use suitable notification intervals.

## 6. Grafana Loki Troubleshooting

### Problem 1: Loki Shows No Logs

Possible causes:

- Log collector is not running.
- Incorrect Loki endpoint.
- Incorrect labels.
- Log files are unavailable.
- Loki ingestion problem.

Investigation:

1. Check Loki service status.
2. Verify the log collector.
3. Test Loki connectivity.
4. Inspect collector configuration.
5. Run a basic LogQL query.

Example:

```logql
{job="varlogs"}
```

Corrective actions:

- Start the collector.
- Correct the Loki endpoint.
- Verify log file permissions.
- Check labels and ingestion configuration.

### Problem 2: Logs Are Delayed

Possible causes:

- Collector buffering.
- Network latency.
- Loki ingestion pressure.
- Resource constraints.

Corrective actions:

- Review collector logs.
- Check network connectivity.
- Inspect Loki resource utilization.
- Review ingestion and buffering settings.

## 7. ELK Stack Troubleshooting

### Problem 1: Elasticsearch is Unavailable

Check service status:

```bash
systemctl status elasticsearch
```

Check API connectivity:

```bash
curl http://localhost:9200
```

Possible causes:

- Service stopped.
- Memory pressure.
- Incorrect configuration.
- Disk space exhausted.
- Network connectivity issue.

### Problem 2: Kibana Cannot Connect to Elasticsearch

Possible causes:

- Elasticsearch is unavailable.
- Incorrect Elasticsearch URL.
- Authentication failure.
- Network restrictions.

Corrective actions:

- Verify Elasticsearch status.
- Check Kibana configuration.
- Verify credentials.
- Review service logs.

### Problem 3: Logstash Is Not Processing Logs

Check service status:

```bash
systemctl status logstash
```

Validate pipeline configuration:

```bash
/usr/share/logstash/bin/logstash \
  --path.settings /etc/logstash \
  --config.test_and_exit
```

Possible causes:

- Invalid pipeline configuration.
- Incorrect input plugin.
- Output connection failure.
- Parsing errors.

## 8. Azure Monitor Troubleshooting

### Problem 1: Azure Resource Metrics Are Missing

Possible causes:

- Incorrect resource selection.
- Unsupported metric.
- Incorrect time range.
- Insufficient permissions.
- Resource is not generating the expected metric.

Investigation:

1. Open Azure Portal.
2. Navigate to the Azure resource.
3. Open Monitoring.
4. Select Metrics.
5. Select the appropriate metric.
6. Review the time range and aggregation.

### Problem 2: Azure Logs Are Missing

Possible causes:

- Diagnostic settings are not configured.
- Destination workspace is incorrect.
- Required data collection is not enabled.
- Data ingestion delay.
- Insufficient access permissions.

Corrective actions:

- Review diagnostic settings.
- Verify the destination workspace.
- Check supported resource logs.
- Verify required collection configuration.
- Check workspace permissions.

### Problem 3: Azure Monitor Alerts Are Not Triggering

Possible causes:

- Incorrect alert condition.
- Incorrect evaluation frequency.
- Incorrect target resource.
- Missing monitoring data.
- Action group configuration issue.

Corrective actions:

- Review the alert rule.
- Verify the signal and threshold.
- Check evaluation settings.
- Verify action group configuration.
- Review alert history.

## 9. Log Analytics Troubleshooting

### Problem 1: KQL Query Returns No Results

Example query:

```kql
Heartbeat
| take 10
```

Possible causes:

- No heartbeat data collected.
- Incorrect workspace selected.
- Wrong time range.
- Data ingestion delay.
- Incorrect table name.

Corrective actions:

- Check workspace selection.
- Expand the time range.
- Verify data collection.
- Inspect available tables.

### Problem 2: KQL Query Is Slow

Possible causes:

- Large time range.
- Broad table search.
- Unnecessary joins.
- Large result sets.

Best practices:

- Filter using `where`.
- Use specific tables.
- Select only required columns.
- Reduce unnecessary joins.
- Limit result sets during investigation.

## 10. Application Insights Troubleshooting

### Problem 1: Application Telemetry Is Missing

Possible causes:

- SDK or OpenTelemetry instrumentation is missing.
- Incorrect connection string.
- Incorrect configuration.
- Network connectivity issue.
- Telemetry ingestion problem.

Corrective actions:

- Verify application instrumentation.
- Check the connection string.
- Review application startup logs.
- Verify outbound connectivity.
- Check the Application Insights resource.

### Problem 2: Application Response Time Is High

Investigation:

1. Open Application Insights.
2. Review Performance.
3. Identify slow requests.
4. Check dependency duration.
5. Review application exceptions.
6. Correlate related traces.

Possible causes:

- Slow database queries.
- External API latency.
- Application code inefficiency.
- Resource constraints.

## 11. Kubernetes Monitoring Troubleshooting

### Problem 1: Pod Metrics Are Missing

Possible causes:

- Metrics Server is unavailable.
- Metrics collection is not configured.
- Pod or node is not ready.
- Required monitoring integration is missing.

Check:

```bash
kubectl top nodes
```

Check pod metrics:

```bash
kubectl top pods -A
```

If these commands fail, investigate Metrics Server availability and configuration.

### Problem 2: Prometheus Cannot Scrape Kubernetes Targets

Possible causes:

- Service discovery configuration issue.
- Incorrect service labels.
- Network restrictions.
- Exporter unavailable.
- Incorrect scrape permissions.

Corrective actions:

- Inspect Prometheus targets.
- Verify service endpoints.
- Check exporter health.
- Review scrape configuration.
- Check required Kubernetes RBAC permissions.

### Problem 3: Grafana Shows Kubernetes Data Incorrectly

Possible causes:

- Incorrect PromQL query.
- Missing Kubernetes metrics.
- Incorrect labels.
- Wrong data source.
- Dashboard compatibility issue.

Corrective actions:

- Verify Prometheus metrics.
- Check dashboard queries.
- Review label names.
- Validate the data source.

## 12. Linux Monitoring Troubleshooting Commands

Check CPU utilization:

```bash
top
```

Check memory:

```bash
free -h
```

Check disk space:

```bash
df -h
```

Check disk usage by directory:

```bash
du -sh /var/log
```

Check network connections:

```bash
ss -tulnp
```

Check system logs:

```bash
journalctl -xe
```

Check service status:

```bash
systemctl status <SERVICE_NAME>
```

These commands help identify infrastructure problems that may affect monitoring.

## 13. Common Troubleshooting Commands

| Command | Purpose |
|---|---|
| curl | Test HTTP connectivity |
| ping | Test basic network reachability |
| ss | Inspect network sockets |
| systemctl status | Check service status |
| journalctl | Inspect systemd logs |
| df -h | Check disk space |
| free -h | Check memory |
| top | Monitor processes |
| kubectl logs | Inspect container logs |
| kubectl describe | Inspect Kubernetes resources |

## 14. Production Incident Troubleshooting Example

Scenario: Application response time suddenly increases.

Investigation workflow:

1. Check application dashboards.
2. Identify when latency increased.
3. Check HTTP error rate.
4. Review dependency duration.
5. Inspect database performance.
6. Check CPU and memory utilization.
7. Review recent deployments.
8. Correlate logs and traces.
9. Identify the root cause.
10. Apply a corrective action.
11. Verify recovery.

Document the incident and preventive actions.

## 15. Troubleshooting Best Practices

- Start with the actual symptom.
- Identify the affected component.
- Check monitoring data sources.
- Verify time ranges.
- Review service health.
- Correlate metrics, logs, and traces.
- Check recent deployments and configuration changes.
- Avoid changing multiple things simultaneously.
- Record findings and corrective actions.
- Verify recovery after applying a fix.
- Document recurring issues.

## 16. Interview Questions

**Q1. What is monitoring troubleshooting?**

It is the process of identifying and resolving issues in monitoring and observability systems.

**Q2. How do you troubleshoot a Prometheus target showing DOWN?**

Check exporter availability, target configuration, network connectivity, firewall rules, and Prometheus logs.

**Q3. Why does Grafana show No Data?**

The data source may be unavailable, the query may be incorrect, or the selected time range may not contain data.

**Q4. How do you troubleshoot missing Azure Monitor logs?**

Check diagnostic settings, destination workspace, collection configuration, time range, and permissions.

**Q5. How do you troubleshoot missing Kubernetes metrics?**

Check Metrics Server, monitoring integrations, node and pod health, and permissions.

**Q6. How do you troubleshoot missing Application Insights telemetry?**

Verify instrumentation, connection string, application configuration, connectivity, and ingestion.

**Q7. What is root cause analysis?**

It is the process of identifying the underlying reason for a problem rather than only fixing its symptoms.

**Q8. What is alert fatigue?**

It is the reduced ability to respond to important alerts due to excessive or irrelevant notifications.

**Q9. Why are logs and metrics both important?**

Metrics help identify abnormal behavior, while logs provide detailed event information for investigation.

**Q10. What should you do after resolving a production monitoring incident?**

Verify recovery, document the root cause, communicate the resolution, and implement preventive improvements.

## 17. Conclusion

Monitoring troubleshooting is an important responsibility of DevOps Engineers.

A structured troubleshooting approach helps identify missing telemetry, incorrect configurations, service failures, alerting problems, and application performance issues.

Engineers should use metrics, logs, traces, and system commands together to identify root causes and maintain production reliability.
