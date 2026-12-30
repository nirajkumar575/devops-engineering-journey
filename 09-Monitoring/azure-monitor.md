# Azure Monitor Fundamentals

## 1. Introduction

Azure Monitor is Microsoft's monitoring service for collecting, analyzing, and acting on telemetry data from Azure resources, applications, and supported environments.

It helps DevOps Engineers monitor infrastructure health, detect issues, troubleshoot failures, and maintain application availability.

## 2. What is Azure Monitor?

Azure Monitor is a centralized monitoring platform for Azure and supported hybrid environments.

It collects different types of monitoring data:

- Metrics.
- Logs.
- Traces.
- Activity information.

It helps organizations understand the performance and health of their infrastructure and applications.

## 3. Why is Azure Monitor Important?

Azure Monitor helps DevOps Engineers:

- Monitor Azure Virtual Machines.
- Monitor App Services.
- Monitor Azure Kubernetes Service (AKS).
- Analyze application performance.
- Detect infrastructure failures.
- Create monitoring alerts.
- Investigate operational issues.
- Monitor resource utilization.
- Improve service availability.

## 4. Azure Monitor Architecture

```text
       Azure Resources
              |
      +-------+-------+
      |       |       |
      v       v       v
     VMs    App     AKS
          Services
      |       |       |
      +-------+-------+
              |
              v
        Azure Monitor
              |
      +-------+-------+
      |       |       |
      v       v       v
   Metrics   Logs   Traces
      |       |
      v       v
 Metrics   Log Analytics
 Explorer   Workspace
      |       |
      +-------+
              |
              v
       Alerts / Workbooks
              |
              v
          DevOps Team
```

## 5. Main Components of Azure Monitor

### Metrics

Metrics are numerical measurements collected at regular intervals.

Examples:

- CPU percentage.
- Memory utilization where supported.
- Network traffic.
- Disk operations.
- Request count.

### Logs

Logs contain detailed records of events and activities.

Examples:

- Application errors.
- VM events.
- Security events.
- Resource diagnostic information.

### Traces

Traces help follow requests across application components and services.

They are useful for investigating distributed application performance.

### Alerts

Alerts notify teams when configured monitoring conditions are met.

Examples:

- High CPU utilization.
- Application availability failure.
- Unusual error rates.

### Workbooks

Azure Monitor Workbooks provide interactive reports and visualizations using monitoring data.

## 6. Azure Monitor Metrics

Metrics provide numerical information about resource performance and health.

Example metrics:

| Resource | Metric |
|---|---|
| Virtual Machine | Percentage CPU |
| Storage Account | Transactions |
| App Service | Requests |
| Load Balancer | Data path availability |
| AKS | CPU and memory utilization metrics through supported monitoring integrations |

Metrics Explorer allows engineers to:

- Select a resource.
- Choose a metric.
- Configure aggregation.
- Apply filters and dimensions.
- Select a time range.
- Create charts.

## 7. Azure Monitor Logs

Azure Monitor Logs allows engineers to query log data collected in Log Analytics workspaces.

Logs are useful for detailed troubleshooting and investigation.

Example use cases:

- Find failed requests.
- Investigate VM events.
- Analyze application exceptions.
- Review resource activity.
- Identify recurring errors.

## 8. What is Log Analytics Workspace?

A Log Analytics Workspace is an Azure resource used to store and query log data collected by Azure Monitor.

It supports Kusto Query Language (KQL).

Example:

```kql
Heartbeat
| take 10
```

This query displays recent records from the Heartbeat table.

Another example:

```kql
Heartbeat
| summarize LastHeartbeat = max(TimeGenerated) by Computer
```

This finds the latest heartbeat timestamp for each computer.

## 9. Azure Monitor Data Collection

Azure Monitor can collect monitoring data from:

- Azure resources.
- Virtual Machines.
- Applications.
- Containers.
- Kubernetes clusters.
- Supported on-premises and hybrid environments.

Data collection methods include:

- Platform metrics.
- Diagnostic settings.
- Azure Monitor Agent.
- Data Collection Rules.
- Application Insights SDKs and supported instrumentation.
- OpenTelemetry integrations.

## 10. What are Diagnostic Settings?

Diagnostic Settings configure how supported Azure resources send platform logs and metrics to destinations.

Common destinations:

- Log Analytics Workspace.
- Storage Account.
- Event Hubs.
- Partner solutions where supported.

Example:

To configure diagnostic settings for a Storage Account:

1. Open the Storage Account in Azure Portal.
2. Navigate to Monitoring.
3. Select Diagnostic settings.
4. Select Add diagnostic setting.
5. Choose available log categories and metrics.
6. Select a destination.
7. Save the configuration.

Important: Available diagnostic categories depend on the Azure resource type.

## 11. What is Azure Monitor Agent?

Azure Monitor Agent (AMA) collects monitoring data from supported virtual machines and other supported environments.

It works with Data Collection Rules.

It can collect:

- Windows event logs.
- Linux system logs.
- Performance counters.
- Other configured data sources.

AMA is the recommended agent for supported Azure VM monitoring scenarios.

## 12. What are Data Collection Rules?

Data Collection Rules (DCRs) define what data to collect, how to process it, and where to send it.

DCRs are used with supported Azure Monitor data collection scenarios.

They help administrators:

- Select data sources.
- Configure collection frequency.
- Filter data.
- Transform supported data.
- Specify destinations.

## 13. Azure Monitor Alerts

Azure Monitor Alerts notify teams when monitoring conditions are satisfied.

Common alert types:

| Alert Type | Purpose |
|---|---|
| Metric Alert | Monitor numerical metric conditions |
| Log Search Alert | Trigger based on query results |
| Activity Log Alert | Monitor subscription or resource activity events |
| Prometheus Alert | Monitor Prometheus metrics through supported Azure Monitor integrations |

Example:

Create an alert when a VM's CPU utilization remains above 80%.

Steps:

1. Open Azure Portal.
2. Select the Virtual Machine.
3. Navigate to Alerts.
4. Select Create alert rule.
5. Select the CPU metric.
6. Configure the threshold.
7. Configure evaluation frequency and duration.
8. Select or create an Action Group.
9. Review and create the alert.

## 14. What is an Action Group?

An Action Group defines the notification and automated actions performed when an Azure Monitor alert fires.

Supported actions can include:

- Email notifications.
- SMS notifications.
- Voice notifications where supported.
- Webhooks.
- Azure Functions.
- Logic Apps.
- Automation runbooks.
- Other supported integrations.

Action Group configuration depends on the selected action type and Azure service capabilities.

## 15. Azure Monitor Workbooks

Workbooks provide interactive monitoring reports.

They can combine:

- Metrics.
- Log queries.
- Charts.
- Tables.
- Text.
- Parameters.

Common use cases:

- VM health dashboards.
- Application performance reports.
- Network monitoring.
- AKS monitoring.
- Operational troubleshooting.

## 16. Azure Monitor vs Log Analytics vs Application Insights

| Service | Main Purpose |
|---|---|
| Azure Monitor | Overall monitoring platform |
| Log Analytics | Query and analyze collected log data |
| Application Insights | Application performance monitoring and diagnostics |
| Azure Monitor Workbooks | Interactive monitoring reports |
| Azure Monitor Alerts | Notifications and automated responses |

These services work together as part of the Azure monitoring ecosystem.

## 17. Azure Monitor CLI Examples

List available metric definitions for a VM:

```bash
az monitor metrics list-definitions \
  --resource <RESOURCE_ID> \
  --output table
```

Retrieve CPU metric data:

```bash
az monitor metrics list \
  --resource <RESOURCE_ID> \
  --metric "Percentage CPU" \
  --interval PT5M
```

List Log Analytics workspaces:

```bash
az monitor log-analytics workspace list \
  --resource-group DevOps-Practice-RG \
  --output table
```

Query a Log Analytics workspace:

```bash
az monitor log-analytics query \
  --workspace <WORKSPACE_ID> \
  --analytics-query "Heartbeat | take 10" \
  --output table
```

Replace placeholders with the actual Azure resource ID and workspace ID.

The querying identity must have the necessary permissions and the workspace must contain the requested data.

## 18. Azure Monitor Security Best Practices

- Use role-based access control (RBAC).
- Restrict access to Log Analytics workspaces.
- Protect diagnostic data.
- Avoid exposing sensitive information in logs.
- Configure appropriate retention periods.
- Use managed identities where supported.
- Secure monitoring endpoints.
- Review alert permissions.
- Monitor unexpected changes to diagnostic settings.
- Apply data collection rules carefully.

## 19. Azure Monitor Cost Management

Azure Monitor costs can depend on:

- Log ingestion volume.
- Log retention.
- Data export.
- Metrics usage.
- Alert configurations.
- Additional monitoring features.

Best practices:

- Collect only required logs.
- Avoid unnecessary high-volume diagnostic categories.
- Review ingestion volume.
- Configure retention according to requirements.
- Monitor Log Analytics workspace usage.
- Use Azure Cost Management to review charges.

Important: Creating diagnostic settings and enabling monitoring can introduce additional charges depending on the destination and data volume.

## 20. Common Azure Monitor Problems

| Problem | Possible Cause | Solution |
|---|---|---|
| No metrics available | Unsupported metric or wrong resource | Verify metric definitions |
| Logs missing | Diagnostic settings not configured | Review diagnostic settings |
| VM logs missing | Agent or DCR issue | Check AMA and DCR configuration |
| KQL query fails | Incorrect query or table name | Verify table schema |
| Alert not firing | Incorrect condition | Review alert rule |
| No notification | Action Group issue | Test notification configuration |
| High monitoring cost | Excessive ingestion | Review data collection |

## 21. Interview Questions

**Q1. What is Azure Monitor?**

Azure Monitor is Microsoft's monitoring platform for collecting, analyzing, and acting on telemetry data from Azure resources and supported environments.

**Q2. What are Azure Monitor metrics?**

Metrics are numerical measurements used to monitor resource performance and health.

**Q3. What is a Log Analytics Workspace?**

It is a centralized resource for storing and querying monitoring log data using KQL.

**Q4. What are Diagnostic Settings?**

They configure supported Azure resources to send platform logs and metrics to monitoring destinations.

**Q5. What is Azure Monitor Agent?**

AMA is an agent used to collect monitoring data from supported virtual machines and environments.

**Q6. What is a Data Collection Rule?**

A DCR defines which data to collect, how to process it, and where to send it.

**Q7. What is an Action Group?**

An Action Group defines notification and automated actions triggered by Azure Monitor alerts.

**Q8. What are Azure Monitor Workbooks?**

Workbooks provide interactive reports and visualizations using monitoring data.

**Q9. What is the difference between Azure Monitor and Application Insights?**

Azure Monitor is the overall monitoring platform, while Application Insights focuses on application performance monitoring and diagnostics.

**Q10. How can you reduce Azure Monitor costs?**

Collect only required data, review ingestion volume, configure retention, and monitor usage through Cost Management
