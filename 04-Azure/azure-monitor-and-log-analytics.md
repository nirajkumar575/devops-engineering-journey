# Azure Monitor and Log Analytics

## 1. What Is Azure Monitor?

Azure Monitor is Microsoft's monitoring service for collecting, analyzing, and acting on telemetry data from Azure resources, applications, and infrastructure.

It helps DevOps engineers understand the health, availability, and performance of cloud environments.

Examples:

- Azure Virtual Machines
- Azure App Services
- Azure SQL Database
- Azure Kubernetes Service (AKS)
- Storage Accounts
- Applications running in Azure

## 2. Why Is Azure Monitor Important?

Azure Monitor helps engineers:

- Monitor cloud resource health.
- Track CPU and memory usage.
- Identify application failures.
- Analyze logs and performance data.
- Configure alerts.
- Troubleshoot production issues.
- Improve application availability.

## 3. Azure Monitor Architecture

A simplified architecture:

```text
       Azure Resources
              |
       +------+------+
       |      |      |
      VM   App Service SQL
       |      |      |
       +------+------+
              |
        Azure Monitor
              |
       +------+------+
       |      |      |
     Metrics Logs  Traces
       |      |      |
       +------+------+
              |
       +------+------+
       |             |
   Dashboards      Alerts
       |             |
       +------+------+
              |
        DevOps Team
```

This is a conceptual architecture. Actual data collection depends on the resource and monitoring configuration.

## 4. Main Components of Azure Monitor

### 4.1 Metrics

Metrics are numerical measurements collected from Azure resources.

Examples:

- CPU percentage
- Network traffic
- Disk operations
- HTTP response time
- Request count

Metrics help engineers identify performance problems.

### 4.2 Logs

Logs contain detailed information about resource and application activities.

Examples:

- Application errors
- Failed requests
- Authentication events
- System events
- Diagnostic records

Azure Monitor Logs stores and analyzes log data using a Log Analytics workspace.

### 4.3 Alerts

Azure Monitor Alerts notify engineers when monitoring conditions are met.

Examples:

- CPU usage exceeds a threshold.
- Application availability decreases.
- A resource experiences an error.
- A log query identifies a failure.

Alerts can trigger actions through configured action groups.

### 4.4 Dashboards and Workbooks

Dashboards and Workbooks help visualize monitoring information.

They can display:

- Resource performance
- Application availability
- Error trends
- Infrastructure health
- Alert information

## 5. What Is Log Analytics Workspace?

A Log Analytics workspace is an Azure resource used to collect, store, and query log data.

It is commonly used with Azure Monitor Logs.

Engineers use it to investigate problems across multiple resources.

Important capabilities:

- Centralized log collection
- Log querying
- Troubleshooting
- Alert creation from log queries
- Log analysis

## 6. What Is Kusto Query Language (KQL)?

Kusto Query Language (KQL) is used to query and analyze log data in Azure Monitor.

Example:

```kusto
Heartbeat
| take 10
```

This query returns up to 10 records from the Heartbeat table, if the table contains data.

Example: Count records by computer.

```kusto
Heartbeat
| summarize TotalRecords = count() by Computer
```

Example: Search recent heartbeat records.

```kusto
Heartbeat
| where TimeGenerated > ago(1h)
| project TimeGenerated, Computer, OSType
| order by TimeGenerated desc
```

The availability of a table depends on which data sources and agents are configured.

## 7. What Is Application Insights?

Application Insights is an application performance monitoring feature of Azure Monitor.

It helps developers and DevOps engineers monitor application behavior.

Important capabilities:

- Request monitoring
- Dependency tracking
- Exception tracking
- Application performance analysis
- Availability tests
- Distributed tracing

Example:

If an ASP.NET Core application responds slowly, Application Insights can help investigate requests, dependencies, and exceptions.

## 8. What Is Azure Monitor Agent?

Azure Monitor Agent (AMA) is an agent used to collect monitoring data from supported machines.

It can collect configured data such as:

- Windows event logs
- Linux system logs
- Performance counters
- Other supported telemetry

Data Collection Rules (DCRs) define what data to collect and where to send it.

## 9. Azure Monitor vs Application Insights vs Log Analytics

| Service | Main Purpose |
|---|---|
| Azure Monitor | Overall monitoring platform |
| Application Insights | Application performance monitoring |
| Log Analytics Workspace | Centralized log storage and querying |
| Azure Monitor Agent | Collects configured machine data |
| Azure Monitor Alerts | Detects conditions and sends notifications |

## 10. Common Azure Monitoring Scenarios

### Scenario 1: High CPU Usage

Problem: An Azure VM is experiencing high CPU utilization.

Possible solution:

1. Open Azure Monitor.
2. Review VM metrics.
3. Identify the time period of high CPU usage.
4. Investigate the processes causing high utilization.
5. Configure an alert if required.

### Scenario 2: Application Failure

Problem: An Azure App Service returns HTTP 500 errors.

Possible solution:

1. Open Application Insights.
2. Review failed requests.
3. Check exceptions.
4. Investigate dependencies.
5. Identify the root cause.
6. Apply the fix and verify recovery.

### Scenario 3: Server Logs Investigation

Problem: A Linux VM is experiencing unexpected errors.

Possible solution:

1. Configure Azure Monitor Agent.
2. Configure an appropriate Data Collection Rule.
3. Send supported logs to a Log Analytics workspace.
4. Query the collected data using KQL.
5. Investigate the failure.

## 11. Best Practices

- Enable monitoring for critical Azure resources.
- Configure appropriate diagnostic settings.
- Use Log Analytics workspaces carefully.
- Create actionable alerts.
- Monitor application dependencies.
- Apply appropriate data retention settings.
- Control monitoring and ingestion costs.
- Secure access using Azure RBAC.
- Review alert rules regularly.

## 12. Common Interview Questions

**Q1. What is Azure Monitor?**

Azure Monitor is Microsoft's platform for collecting, analyzing, and acting on telemetry data from Azure resources and applications.

**Q2. What is Log Analytics Workspace?**

It is an Azure resource used to collect, store, and query log data.

**Q3. What is KQL?**

Kusto Query Language is used to query and analyze log data in Azure Monitor.

**Q4. What is Application Insights?**

Application Insights is an application performance monitoring feature of Azure Monitor.

**Q5. What is Azure Monitor Agent?**

It is an agent used to collect configured monitoring data from supported machines.

**Q6. What is a Data Collection Rule?**

A Data Collection Rule defines which monitoring data should be collected and where it should be sent.

**Q7. What is the difference between metrics and logs?**

Metrics are numerical measurements used to monitor performance, while logs provide detailed records of events and activities.

**Q8. How would you troubleshoot an Azure App Service returning HTTP 500 errors?**

I would investigate failed requests, application exceptions, dependencies, and relevant logs using Application Insights and Azure Monitor.

## 13. Practical Lab (Future Practice)

In a future Azure lab, we will:

1. Open Azure Portal.
2. Explore Azure Monitor.
3. Create a Log Analytics workspace.
4. Connect supported resources.
5. Explore metrics and logs.
6. Run basic KQL queries.
7. Configure an alert rule.
8. Investigate an application failure.

Note: Log ingestion, retention, and other Azure monitoring features may incur charges. Check pricing before enabling additional data collection.

## Conclusion

Azure Monitor provides centralized monitoring capabilities for Azure infrastructure and applications.

Log Analytics helps engineers query and investigate log data.

Application Insights helps monitor application performance.

These services are important for Azure DevOps Engineers responsible for production monitoring and troubleshooting.
