# Azure Log Analytics and Kusto Query Language (KQL)

## 1. Introduction

Azure Log Analytics is a service within Azure Monitor used to collect, store, query, and analyze log data.

It uses Kusto Query Language (KQL) to investigate monitoring data.

DevOps Engineers use Log Analytics to troubleshoot infrastructure, analyze application failures, monitor Azure resources, and investigate production incidents.

## 2. What is Log Analytics?

Log Analytics allows engineers to analyze log data stored in a Log Analytics Workspace.

Common use cases:

- Investigate Virtual Machine issues.
- Analyze application errors.
- Monitor system events.
- Find failed requests.
- Investigate security events.
- Troubleshoot Azure resources.
- Create monitoring reports.

## 3. What is a Log Analytics Workspace?

A Log Analytics Workspace is an Azure resource that stores log data collected from supported monitoring sources.

Important characteristics:

- Centralized log storage.
- KQL-based querying.
- Access control using Azure RBAC.
- Configurable data retention.
- Integration with Azure Monitor.
- Support for multiple data sources.

## 4. Log Analytics Architecture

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
        Data Collection
               |
               v
        Azure Monitor
               |
               v
       Log Analytics Workspace
               |
               v
          KQL Queries
               |
               v
       Analysis and Reports
               |
               v
           DevOps Team
```

## 5. What is KQL?

Kusto Query Language (KQL) is a query language used to explore and analyze data in Azure Data Explorer and Azure Monitor Logs.

It helps engineers:

- Filter records.
- Search events.
- Sort results.
- Calculate statistics.
- Group records.
- Join datasets.
- Investigate errors.

KQL is commonly used in Log Analytics, Application Insights, and Microsoft Sentinel.

## 6. KQL Query Structure

A basic KQL query contains:

1. Table name.
2. Pipe operator.
3. Query operator.
4. Optional additional operators.

Example:

```kql
Heartbeat
| take 10
```

Explanation:

- `Heartbeat` selects the table.
- `|` passes the result to the next operator.
- `take 10` returns up to 10 records.

## 7. Common KQL Operators

| Operator | Purpose |
|---|---|
| where | Filter records |
| project | Select columns |
| extend | Create calculated columns |
| summarize | Aggregate data |
| sort by | Sort records |
| take | Return a limited number of records |
| count | Count records |
| distinct | Return unique values |
| join | Combine datasets |
| render | Visualize query results |

## 8. View Available Tables

To explore available tables, use the Log Analytics workspace Tables section.

Example KQL:

```kql
search *
| summarize RecordCount = count() by $table
| sort by RecordCount desc
```

This searches available records and summarizes the number of records by table.

Note: Broad searches can be expensive in large workspaces. Prefer querying specific tables and time ranges when possible.

## 9. View Recent Heartbeat Records

```kql
Heartbeat
| take 10
```

This returns up to 10 heartbeat records.

## 10. Filter Records Using where

The `where` operator filters records based on conditions.

Example:

```kql
Heartbeat
| where Computer == "server01"
```

This filters records for a specific computer.

Filter by time:

```kql
Heartbeat
| where TimeGenerated > ago(1h)
```

This returns records generated during the last hour.

## 11. Select Columns Using project

The `project` operator selects specific columns.

Example:

```kql
Heartbeat
| project TimeGenerated, Computer, OSType
```

This displays only the selected columns.

## 12. Sort Records

The `sort by` operator sorts records.

Example:

```kql
Heartbeat
| sort by TimeGenerated desc
```

This displays the newest records first.

## 13. Count Records

The `count` operator returns the number of records.

Example:

```kql
Heartbeat
| count
```

This counts all records in the selected table and time scope.

## 14. Summarize Data

The `summarize` operator performs aggregation.

Example:

```kql
Heartbeat
| summarize TotalRecords = count() by Computer
```

This counts heartbeat records for each computer.

Other useful aggregation functions:

- count()
- avg()
- max()
- min()
- sum()
- dcount()

## 15. Analyze Failed Requests

For Application Insights data available in the `requests` table:

```kql
requests
| where success == false
| project timestamp, name, resultCode, duration
| sort by timestamp desc
```

This displays failed application requests.

The `requests` table and its columns depend on the Application Insights workspace schema.

## 16. Analyze Application Exceptions

```kql
exceptions
| project timestamp, type, outerMessage
| sort by timestamp desc
```

This displays recent application exceptions.

## 17. Analyze HTTP Server Errors

```kql
requests
| where toint(resultCode) between (500 .. 599)
| summarize ErrorCount = count() by bin(timestamp, 5m)
| render timechart
```

This displays HTTP 5xx errors in five-minute intervals.

## 18. Find Computer Heartbeat Status

```kql
Heartbeat
| summarize LastHeartbeat = max(TimeGenerated) by Computer
| sort by LastHeartbeat desc
```

This identifies the latest heartbeat timestamp recorded for each computer.

A missing or old heartbeat can indicate a data collection or connectivity problem. It does not automatically prove that a machine is down.

## 19. Use extend to Create Calculated Columns

The `extend` operator creates calculated columns.

Example:

```kql
Heartbeat
| extend ComputerName = tostring(Computer)
| project ComputerName, TimeGenerated
```

This creates a new column named `ComputerName`.

## 20. Use distinct to Find Unique Values

Example:

```kql
Heartbeat
| distinct Computer
```

This returns unique computer names.

## 21. Use join to Combine Tables

The `join` operator combines records from two datasets using matching columns.

Example:

```kql
Heartbeat
| join kind=inner (
    Heartbeat
    | summarize LastSeen = max(TimeGenerated) by Computer
) on Computer
| project Computer, TimeGenerated, LastSeen
```

This is a basic illustration of joining datasets. For actual operational analysis, select appropriate tables and join keys.

Common join types include:

- inner
- leftouter
- rightouter
- fullouter
- innerunique

## 22. Analyze Logs Over a Specific Time Range

Example:

```kql
Heartbeat
| where TimeGenerated between (ago(24h) .. now())
| summarize TotalHeartbeats = count() by Computer
```

This counts heartbeat records for each computer over the last 24 hours.

## 23. Create a Timechart

Example:

```kql
Heartbeat
| summarize TotalHeartbeats = count() by bin(TimeGenerated, 1h)
| render timechart
```

This displays heartbeat counts over hourly intervals.

## 24. Common Log Analytics Tables

Some commonly used tables include:

| Table | Purpose |
|---|---|
| Heartbeat | Machine heartbeat records |
| Syslog | Linux system log events |
| Event | Windows event records |
| Perf | Performance counter data |
| AzureActivity | Azure subscription activity events |
| requests | Application request telemetry |
| exceptions | Application exception telemetry |
| traces | Application trace messages |

Table availability depends on the configured data sources, collection rules, and workspace schema.

## 25. Run KQL Queries in Azure Portal

Steps:

1. Open Azure Portal.
2. Search for Log Analytics Workspaces.
3. Open your workspace.
4. Navigate to Logs.
5. Select the relevant table.
6. Enter a KQL query.
7. Select Run.
8. Review the results.

## 26. Azure CLI Examples

List Log Analytics workspaces:

```bash
az monitor log-analytics workspace list \
  --resource-group DevOps-Practice-RG \
  --output table
```

Show workspace details:

```bash
az monitor log-analytics workspace show \
  --resource-group DevOps-Practice-RG \
  --workspace-name <WORKSPACE_NAME>
```

Query workspace logs:

```bash
az monitor log-analytics query \
  --workspace <WORKSPACE_ID> \
  --analytics-query "Heartbeat | take 10" \
  --output table
```

Replace placeholders with actual workspace information.

The signed-in identity must have the required permissions to query the workspace.

## 27. Common KQL Problems

| Problem | Possible Cause | Solution |
|---|---|---|
| Table not found | Data not collected or incorrect table name | Check workspace tables |
| No results | Wrong time range | Expand the time range |
| Column not found | Incorrect column name | Inspect table schema |
| Query syntax error | Incorrect KQL syntax | Review operators |
| Slow query | Large data scan | Filter by time and table |
| Permission denied | Missing access rights | Review workspace permissions |

## 28. KQL Best Practices

- Start with a specific table.
- Filter records using `where`.
- Apply time filters early.
- Select only required columns using `project`.
- Use `summarize` for aggregation.
- Avoid unnecessary broad searches.
- Use meaningful column names.
- Validate queries before creating alerts.
- Review query execution performance.
- Follow data retention and access policies.

## 29. Interview Questions

**Q1. What is Azure Log Analytics?**

It is a service used to collect, store, query, and analyze log data in Azure Monitor.

**Q2. What is a Log Analytics Workspace?**

It is a centralized Azure resource for storing and querying monitoring logs.

**Q3. What is KQL?**

Kusto Query Language is used to query and analyze monitoring data.

**Q4. What does the where operator do?**

It filters records based on specified conditions.

**Q5. What is the purpose of summarize?**

It aggregates records using functions such as count, sum, average, minimum, and maximum.

**Q6. What is the difference between project and extend?**

`project` selects or renames columns, while `extend` creates calculated columns.

**Q7. What does ago(1h) mean?**

It represents the time one hour before the current time.

**Q8. What is the Heartbeat table?**

It stores heartbeat records from monitored machines.

**Q9. How do you find application exceptions?**

Query the `exceptions` table and inspect exception fields.

**Q10. How can you optimize KQL queries?**

Use specific tables, time filters, selected columns, and efficient aggregation.

## 30. Conclusion

Azure Log Analytics and K
