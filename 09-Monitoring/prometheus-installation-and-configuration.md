# Prometheus Installation and Configuration

## 1. Introduction

Prometheus is an open-source monitoring system used to collect and store time-series metrics from servers, applications, and infrastructure.

Before using Prometheus for monitoring, we need to install it and configure monitoring targets.

This document explains Prometheus installation, configuration, and basic validation.

## 2. System Requirements

For a basic learning environment:

- Linux operating system.
- Supported Prometheus release.
- Minimum 1 CPU core.
- Sufficient RAM and disk space.
- Network access to monitoring targets.
- A user account with appropriate permissions.

Production requirements depend on the number of targets, scrape frequency, retention period, and metric cardinality.

## 3. Prometheus Installation Methods

Prometheus can be installed using different methods:

1. Precompiled binaries.
2. Docker containers.
3. Kubernetes using Helm.
4. Prometheus Operator.
5. Managed monitoring services.

For learning purposes, installing the Linux binary helps understand its configuration and service management.

## 4. Download Prometheus

Download the official release from:

https://prometheus.io/download/

Select the appropriate Linux architecture and release.

Example commands for a Linux AMD64 system:

```bash
VERSION="REPLACE_WITH_VERSION"
wget "https://github.com/prometheus/prometheus/releases/download/v${VERSION}/prometheus-${VERSION}.linux-amd64.tar.gz"
```

Extract the archive:

```bash
tar -xvf prometheus-*.linux-amd64.tar.gz
```

Move into the extracted directory:

```bash
cd prometheus-*.linux-amd64
```

Note: Replace the version placeholder with a current supported release. Do not assume that an old version remains suitable for production.

## 5. Explore Prometheus Files

The extracted directory contains important files:

| File | Purpose |
|---|---|
| prometheus | Prometheus server executable |
| promtool | Configuration and rule validation tool |
| prometheus.yml | Main configuration file |
| consoles | Console templates |
| console_libraries | Console helper libraries |

Check the files:

```bash
ls -lh
```

## 6. Create Prometheus User and Directories

For a Linux server installation, create a dedicated system user:

```bash
sudo useradd \
  --system \
  --no-create-home \
  --shell /usr/sbin/nologin \
  prometheus
```

Create configuration and data directories:

```bash
sudo mkdir -p /etc/prometheus
sudo mkdir -p /var/lib/prometheus
```

Assign ownership:

```bash
sudo chown prometheus:prometheus /var/lib/prometheus
```

A dedicated service account follows the principle of least privilege.

## 7. Install Prometheus Binaries

Copy the executables:

```bash
sudo cp prometheus /usr/local/bin/
sudo cp promtool /usr/local/bin/
```

Set ownership:

```bash
sudo chown root:root /usr/local/bin/prometheus
sudo chown root:root /usr/local/bin/promtool
```

Verify installation:

```bash
prometheus --version
```

```bash
promtool --version
```

## 8. Configure Prometheus

The main configuration file is:

```text
/etc/prometheus/prometheus.yml
```

Example configuration:

```yaml
global:
  scrape_interval: 15s
  evaluation_interval: 15s

scrape_configs:
  - job_name: "prometheus"
    static_configs:
      - targets:
          - "localhost:9090"
```

Explanation:

- `global`: Defines global settings.
- `scrape_interval`: Defines how frequently metrics are collected.
- `evaluation_interval`: Defines how frequently alerting and recording rules are evaluated.
- `scrape_configs`: Defines monitoring jobs.
- `job_name`: Identifies a monitoring job.
- `targets`: Contains the monitoring endpoints.

## 9. Set Configuration Permissions

Copy the configuration file:

```bash
sudo cp prometheus.yml /etc/prometheus/prometheus.yml
```

Set ownership:

```bash
sudo chown root:prometheus /etc/prometheus/prometheus.yml
```

Set permissions:

```bash
sudo chmod 640 /etc/prometheus/prometheus.yml
```

The Prometheus service user needs read access to the configuration file.

## 10. Validate Configuration

Use `promtool` to validate the configuration:

```bash
promtool check config /etc/prometheus/prometheus.yml
```

A successful validation confirms that the configuration syntax is valid.

Validation does not guarantee that every configured target is reachable.

## 11. Create a Systemd Service

Create the service file:

```text
/etc/systemd/system/prometheus.service
```

Example:

```ini
[Unit]
Description=Prometheus Monitoring Service
Wants=network-online.target
After=network-online.target

[Service]
User=prometheus
Group=prometheus
Type=simple

ExecStart=/usr/local/bin/prometheus \
  --config.file=/etc/prometheus/prometheus.yml \
  --storage.tsdb.path=/var/lib/prometheus

Restart=on-failure

[Install]
WantedBy=multi-user.target
```

This service runs Prometheus under a dedicated user and stores its data in `/var/lib/prometheus`.

## 12. Start Prometheus Service

Reload systemd:

```bash
sudo systemctl daemon-reload
```

Enable Prometheus at startup:

```bash
sudo systemctl enable prometheus
```

Start the service:

```bash
sudo systemctl start prometheus
```

Check service status:

```bash
sudo systemctl status prometheus
```

## 13. Access Prometheus Web UI

By default, Prometheus listens on port 9090.

Open:

```text
http://SERVER_IP:9090
```

For a local installation:

```text
http://localhost:9090
```

The web interface provides:

- Query interface.
- Targets page.
- Alerts page.
- Status information.

Do not expose the Prometheus UI publicly without suitable network restrictions and security controls.

## 14. Verify Prometheus Targets

Open:

```text
http://localhost:9090/targets
```

The Targets page displays configured monitoring targets.

Common target states:

| State | Meaning |
|---|---|
| UP | Target is successfully scraped |
| DOWN | Prometheus cannot successfully scrape the target |
| UNKNOWN | Target status is not yet established |

The Prometheus server itself should appear as an UP target when the configuration is correct.

## 15. Install Node Exporter

Node Exporter exposes Linux system metrics for Prometheus.

Download the official release from:

https://prometheus.io/download/

Extract the downloaded archive and install the `node_exporter` binary.

Example:

```bash
sudo cp node_exporter /usr/local/bin/
```

Create a dedicated user:

```bash
sudo useradd \
  --system \
  --no-create-home \
  --shell /usr/sbin/nologin \
  node_exporter
```

## 16. Create Node Exporter Service

Create:

```text
/etc/systemd/system/node_exporter.service
```

Example:

```ini
[Unit]
Description=Prometheus Node Exporter
Wants=network-online.target
After=network-online.target

[Service]
User=node_exporter
Group=node_exporter
Type=simple

ExecStart=/usr/local/bin/node_exporter

Restart=on-failure

[Install]
WantedBy=multi-user.target
```

Reload systemd:

```bash
sudo systemctl daemon-reload
```

Enable and start the service:

```bash
sudo systemctl enable node_exporter
sudo systemctl start node_exporter
```

Verify:

```bash
sudo systemctl status node_exporter
```

By default, Node Exporter exposes metrics on port 9100.

Test the endpoint:

```bash
curl http://localhost:9100/metrics
```

## 17. Add Node Exporter to Prometheus

Edit:

```text
/etc/prometheus/prometheus.yml
```

Add another scrape job:

```yaml
global:
  scrape_interval: 15s
  evaluation_interval: 15s

scrape_configs:
  - job_name: "prometheus"
    static_configs:
      - targets:
          - "localhost:9090"

  - job_name: "node-exporter"
    static_configs:
      - targets:
          - "localhost:9100"
```

Validate the configuration:

```bash
promtool check config /etc/prometheus/prometheus.yml
```

Restart Prometheus:

```bash
sudo systemctl restart prometheus
```

Check the targets page:

```text
http://localhost:9090/targets
```

Both Prometheus and Node Exporter should show UP when their endpoints are reachable and correctly configured.

## 18. Useful Prometheus Queries

Open the Prometheus query interface.

Check target status:

```promql
up
```

Check CPU time:

```promql
process_cpu_seconds_total
```

Check available memory:

```promql
node_memory_MemAvailable_bytes
```

Check total memory:

```promql
node_memory_MemTotal_bytes
```

Check CPU idle time:

```promql
rate(node_cpu_seconds_total{mode="idle"}[5m])
```

## 19. Troubleshooting

### Prometheus Service Not Starting

```bash
sudo systemctl status prometheus
sudo journalctl -u prometheus -n 50 --no-pager
```

Check configuration:

```bash
promtool check config /etc/prometheus/prometheus.yml
```

### Node Exporter Target DOWN

Check the service:

```bash
sudo systemctl status node_exporter
```

Check the endpoint:

```bash
curl http://localhost:9100/metrics
```

Check firewall rules and network connectivity.

### Port Already in Use

Check port 9090:

```bash
sudo ss -lntp | grep 9090
```

Check port 9100:

```bash
sudo ss -lntp | grep 9100
```

### Permission Issues

Check directory permissions:

```bash
ls -ld /var/lib/prometheus
```

Check configuration permissions:

```bash
ls -l /etc/prometheus/prometheus.yml
```

## 20. Security Best Practices

- Run Prometheus using a dedicated system user.
- Restrict access to ports 9090 and 9100.
- Avoid exposing monitoring endpoints publicly.
- Use network firewalls.
- Protect configuration files.
- Use TLS and authentication through an appropriate secure architecture when required.
- Monitor disk usage and data retention.
- Keep Prometheus and exporters updated.
- Back up important configuration files.

## 21. Interview Questions

**Q1. What is the default Prometheus port?**

9090.

**Q2. What is the default Node Exporter port?**

9100.

**Q3. What is the Prometheus configuration file?**

`prometheus.yml`.

**Q4. What is the purpose of Node Exporter?**

It exposes Linux system metrics for Prometheus.

**Q5. How do you validate Prometheus configuration?**

Using `promtool check config`.

**Q6. How do you check Prometheus service status?**

Using `systemctl status prometheus`.

**Q7. How do you check Prometheus logs?**

Using `journalctl -u prometheus`.

**Q8. What does an UP target indicate?**

Prometheus can successfully scrape the target.

**Q9. What is the purpose of systemd?**

It manages Linux services, including starting, stopping, and enabling services at boot.

**Q10. Why should Prometheus run under a dedicated user?**

To reduce security risks and follow least-privilege principles.

## 22. Conclusion

Prometheus installation and configuration are the first practical steps toward building a monitoring system.

After installing Prometheus and Node Exporter, we can collect Linux system metrics and monitor target availability.

The next step is learning PromQL to query and analyze collected metrics.
