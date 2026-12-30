# Azure Application Insights

## 1. Introduction

Azure Application Insights is an Application Performance Monitoring (APM) service within Azure Monitor.

It helps developers and DevOps Engineers monitor application performance, detect failures, investigate exceptions, and understand application behavior.

It is commonly used for web applications, APIs, and distributed applications.

## 2. What is Application Performance Monitoring (APM)?

APM is the process of monitoring application availability, performance, and reliability.

APM helps teams:

- Detect application failures.
- Monitor response times.
- Identify slow requests.
- Track application dependencies.
- Investigate exceptions.
- Analyze user activity.
- Troubleshoot production issues.

## 3. What is Azure Application Insights?

Application Insights collects application telemetry and provides tools to analyze it.

Important capabilities:

- Application request monitoring.
- Exception tracking.
- Dependency tracking.
- Distributed tracing.
- Performance analysis.
- Availability testing.
- Application maps.
- Live metrics.
- KQL-based log analysis.

## 4. Application Insights Architecture

```text
        User Request
             |
             v
      Web Application
             |
       Application SDK
             |
             v
    Application Telemetry
             |
             v
       Azure Monitor
             |
             v
   Application Insights
             |
       +-----+------+
       |     |      |
       v     v      v
    Requests Errors Traces
       |     |      |
       +-----+------+
             |
             v
       Analysis and
      Troubleshooting
```

## 5. Application Insights Telemetry

Telemetry is information collected about application behavior and performance.

Common telemetry types:

| Telemetry | Purpose |
|---|---|
| Requests | Tracks incoming application requests |
| Dependencies | Tracks calls to external services |
| Exceptions | Tracks application exceptions |
| Traces | Stores diagnostic messages |
| Events | Tracks custom application events |
| Metrics | Tracks numerical measurements |
| Availability | Tracks application availability |

## 6. Requests Monitoring

Requests telemetry tracks incoming HTTP requests.

Important information:

- Request name.
- URL.
- Response status code.
- Duration.
- Success or failure.
- Timestamp.

Example KQL:

```kql
requests
| project timestamp, name, resultCode, duration, success
| sort by timestamp desc
```

This query displays recent application requests.

## 7. Failed Request Analysis

Application failures can affect customer experience and business operations.

Example:

```kql
requests
| where success == false
| project timestamp, name, resultCode, duration
| sort by timestamp desc
```

This query identifies failed application requests.

To count failures:

```kql
requests
| where success == false
| summarize FailedRequests = count() by bin(timestamp, 5m)
| render timechart
```

## 8. Exception Monitoring

Exceptions telemetry helps identify application errors.

Example:

```kql
exceptions
| project timestamp, type, outerMessage
| sort by timestamp desc
```

To count exceptions by type:

```kql
exceptions
| summarize ExceptionCount = count() by type
| sort by ExceptionCount desc
```

This helps identify frequently occurring exceptions.

## 9. Dependency Monitoring

Dependencies are external services or components that an application communicates with.

Examples:

- SQL Server.
- Azure SQL Database.
- REST APIs.
- External web services.
- Storage services.

Example KQL:

```kql
dependencies
| project timestamp, name, target, type, duration, success
| sort by timestamp desc
```

To find failed dependencies:

```kql
dependencies
| where success == false
| project timestamp, name, target, resultCode, duration
| sort by timestamp desc
```

Dependency monitoring helps identify database and external API performance problems.

## 10. Distributed Tracing

Distributed tracing tracks a request as it travels through multiple services.

Example:

```text
       User Request
             |
             v
        API Gateway
             |
             v
       Order Service
             |
             v
       Payment Service
             |
             v
        SQL Database
```

Distributed tracing helps engineers understand:

- Where a request is delayed.
- Which service failed.
- How services communicate.
- Which dependency causes performance problems.

Application Insights uses operation and correlation identifiers to connect related telemetry.

## 11. Application Map

Application Map provides a visual representation of application components and their dependencies.

It helps engineers:

- Understand service relationships.
- Identify failing components.
- Investigate dependency problems.
- Analyze application architecture.

## 12. Performance Monitoring

Application performance monitoring helps identify slow requests and operations.

Example:

```kql
requests
| summarize AverageDuration = avg(duration)
    by bin(timestamp, 5m)
| render timechart
```

To find slow requests:

```kql
requests
| where duration > 2s
| project timestamp, name, duration, resultCode
| sort by duration desc
```

This identifies requests taking longer than two seconds.

## 13. Availability Testing

Availability testing checks whether an application endpoint is reachable and responding correctly.

It helps monitor:

- Website availability.
- API availability.
- Response time.
- Endpoint failures.
- Application uptime.

Availability tests can be configured using supported Application Insights testing capabilities.

Note: Availability test options and configuration depend on the current Azure service capabilities and region.

## 14. Live Metrics

Live Metrics provides near real-time application telemetry.

It helps monitor:

- Incoming requests.
- Failed requests.
- Server response time.
- Dependency calls.
- Exceptions.
- Application activity.

It is useful during deployments and production incidents.

## 15. Custom Telemetry

Developers can send custom telemetry to track business-specific application behavior.

Examples:

- User registration.
- Order creation.
- Payment processing.
- Product purchases.
- Custom business events.

Custom telemetry helps monitor application behavior beyond standard HTTP requests and exceptions.

## 16. Application Insights with .NET

Application Insights supports .NET applications through the Azure Monitor OpenTelemetry distribution and supported Application Insights SDK integrations.

For a modern ASP.NET Core application, install the Azure Monitor OpenTelemetry package:

```bash
dotnet add package Azure.Monitor.OpenTelemetry.AspNetCore
```

Configure telemetry in `Program.cs`:

```csharp
using Azure.Monitor.OpenTelemetry.AspNetCore;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddOpenTelemetry()
    .UseAzureMonitor();

var app = builder.Build();

app.MapGet("/", () => "Application is running");

app.Run();
```

Configure the connection string using application configuration or an environment variable:

```text
APPLICATIONINSIGHTS_CONNECTION_STRING
```

Use the connection string from the Application Insights resource.

Avoid hardcoding connection strings in source code or committing secrets to GitHub.

## 17. Application Insights in Azure Portal

Steps:

1. Open Azure Portal.
2. Search for Application Insights.
3. Create or open an Application Insights resource.
4. Configure the application to send telemetry.
5. Open the resource.
6. Explore Live Metrics.
7. Open Failures to investigate errors.
8. Open Performance to analyze response times.
9. Use Logs to execute KQL queries.
10. Review Application Map to understand dependencies.

## 18. Application Insights KQL Queries

### View Recent Requests

```kql
requests
| take 20
```

### Find Failed Requests

```kql
requests
| where success == false
| project timestamp, name, resultCode
```

### Find HTTP 5xx Errors

```kql
requests
| where toint(resultCode) between (500 .. 599)
| summarize ErrorCount = count() by bin(timestamp, 5m)
| render timechart
```

### Find Slow Dependencies

```kql
dependencies
| where duration > 1s
| project timestamp, name, target, duration
| sort by duration desc
```

### Analyze Exceptions

```kql
exceptions
| summarize TotalExceptions = count() by type
| sort by TotalExceptions desc
```

Note: These queries assume the corresponding telemetry tables and columns exist in the workspace schema.

## 19. Application Insights vs Log Analytics

| Feature | Application Insights | Log Analytics |
|---|---|---|
| Primary purpose | Application monitoring | Centralized log analysis |
| Main focus | Application performance | Infrastructure and operational logs |
| Requests | Built-in telemetry | Depends on collected data |
| Exceptions | Application exception telemetry | Can analyze collected exception data |
| Dependencies | Application dependency tracking | Depends on available tables |
| Query language | KQL | KQL |
| Integration | Azure Monitor | Azure Monitor |

Application Insights telemetry can be stored in a Log Analytics Workspace when workspace-based configuration is used.

## 20. Production Troubleshooting Scenarios

### Scenario 1: Application is Slow

Possible causes:

- Slow database queries.
- External API latency.
- High CPU utilization.
- Memory pressure.
- Inefficient application code.

Investigation:

1. Open Application Insights.
2. Review Performance.
3. Identify slow requests.
4. Check dependency duration.
5. Investigate application traces.
6. Fix the root cause.

### Scenario 2: HTTP 500 Errors

Possible causes:

- Unhandled exceptions.
- Database connection failures.
- Configuration problems.
- Application deployment issues.

Investigation:

1. Open Failures.
2. Identify affected operations.
3. Review exception details.
4. Check dependency failures.
5. Compare errors with recent deployments.

### Scenario 3: Database Calls Are Slow

Possible causes:

- Missing database indexes.
- Slow SQL queries.
- Database resource limitations.
- Network latency.

Investigation:

1. Open Dependencies.
2. Filter database calls.
3. Review dependency duration.
4. Identify slow operations.
5. Coordinate with the database team.

## 21. Application Insights Best Practices
