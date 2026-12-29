# Prometheus Node Exporter

## 1. What is Node Exporter?

Node Exporter is a Prometheus exporter that exposes hardware and operating system metrics from Linux and Unix-like systems.

Prometheus collects these metrics to monitor server performance.

## 2. Why Do We Use Node Exporter?

Node Exporter helps DevOps Engineers monitor:

- CPU utilization
- Memory usage
- Disk space
- Disk I/O
- Network traffic
- System uptime
- Filesystem availability

## 3. How Node Exporter Works

Node Exporter collects system metrics and exposes them through an HTTP endpoint.

Prometheus periodically scrapes this endpoint.

```text
Linux Server
     |
     v
Node Exporter
     |
     v
Metrics Endpoint (:9100)
     |
     v
Prometheus (:9090)
     |
     v
Grafana (:3000)
     |
     v
Monitoring Dashboard
```

## 4. Default Port

Node Exporter commonly listens on:

```text
9100
```

Its default metrics endpoint is:

```text
http://localhost:9100/metrics
```

Restrict network access to this endpoint.

## 5. Important Node Exporter Metrics

| Metric | Description |
|---|---|
| `node_cpu_seconds_total` | CPU time by mode |
| `node_memory_MemTotal_bytes` | Total system memory |
| `node_memory_MemAvailable_bytes` | Available memory |
| `node_filesystem_size_bytes` | Filesystem size |
| `node_filesystem_avail_bytes` | Available filesystem space |
| `node_network_receive_bytes_total` | Network bytes received |
| `node_network_transmit_bytes_total` | Network bytes transmitted |
| `node_load1` | System load average over one minute |

## 6. Install Node Exporter on Linux

For a future Ubuntu lab, download the official Node Exporter release from the Prometheus project.

Official documentation:

https://prometheus.io/docs/guides/node-exporter/

After installing and configuring Node Exporter as a system service, verify that it is running.

Check service status:

```bash
sudo systemctl status prometheus-node-exporter
```

Note: The service name depends on how Node Exporter was installed. A manually installed binary may use a different service name.

Check the metrics endpoint:

```bash
curl http://localhost:9100/metrics
```

## 7. Configure Prometheus

Add Node Exporter as a scrape target in `prometheus.yml`.

```yaml
scrape_configs:
  - job_name: "node-exporter"
    static_configs:
      - targets: ["localhost:9100"]
```

If Prometheus runs on another server, replace `localhost` with the reachable IP address or hostname of the Linux server.

Reload or restart Prometheus using the method configured in your environment.

## 8. Useful PromQL Queries

### CPU Usage Percentage

```promql
100 * (1 - avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])))
```

### Memory Usage Percentage

```promql
100 * (1 - node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)
```

### Disk Usage Percentage

```promql
100 * (1 - node_filesystem_avail_bytes{fstype!~"tmpfs|overlay"} / node_filesystem_size_bytes{fstype!~"tmpfs|overlay"})
```

### Network Receive Rate

```promql
rate(node_network_receive_bytes_total[5m])
```

### Network Transmit Rate

```promql
rate(node_network_transmit_bytes_total[5m])
```

These queries may need additional filters to exclude virtual, temporary, or unwanted interfaces and filesystems.

## 9. Node Exporter with Grafana

After Prometheus successfully collects Node Exporter metrics:

1. Configure Prometheus as a Grafana data source.
2. Create a new dashboard.
3. Add CPU usage visualization.
4. Add memory usage visualization.
5. Add disk usage visualization.
6. Add network traffic visualization.
7. Configure alerts for important conditions.

## 10. Security Best Practices

1. Run Node Exporter with a dedicated, unprivileged service account.
2. Avoid exposing port 9100 publicly.
3. Allow access only from trusted monitoring systems.
4. Keep Node Exporter updated.
5. Monitor the exporter service itself.
6. Use firewall rules to restrict access.

## 11. Interview Questions

**Q1. What is Node Exporter?**

Node Exporter is a Prometheus exporter that exposes Linux system metrics.

**Q2. What is the default Node Exporter port?**

9100.

**Q3. Which metrics can Node Exporter collect?**

CPU, memory, disk, network, and other operating system metrics.

**Q4. How does Prometheus collect Node Exporter metrics?**

Prometheus scrapes the Node Exporter HTTP metrics endpoint.

**Q5. What is the purpose of the `/metrics` endpoint?**

It exposes metrics in a format that Prometheus can scrape.

**Q6. Can Node Exporter monitor Windows servers?**

Node Exporter is designed for Unix-like systems. Windows servers commonly use Windows Exporter.

## 12. Practical Lab (For Future Practice)

1. Prepare an Ubuntu Linux server.
2. Install Node Exporter.
3. Verify the Node Exporter service.
4. Open the `/metrics` endpoint.
5. Configure Prometheus to scrape Node Exporter.
6. Verify the target status in Prometheus.
7. Run CPU and memory PromQL queries.
8. Create a Grafana Linux monitoring dashboard.

## Conclusion

Node Exporter is an essential tool for Linux server monitoring. It exposes system metrics that Prometheus can collect and Grafana can visualize.
