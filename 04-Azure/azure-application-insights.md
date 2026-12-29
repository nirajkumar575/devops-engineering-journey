# Azure Application Insights

## 1. What Is Application Insights?

Azure Application Insights is an Application Performance Monitoring (APM) feature of Azure Monitor.

It helps developers and DevOps engineers monitor application availability, performance, failures, and dependencies.

It is commonly used with:

- ASP.NET Core applications
- .NET applications
- Java applications
- Node.js applications
- Python applications
- Other supported application environments

## 2. Why Is Application Insights Important?

Application Insights helps teams:

- Monitor application performance.
- Track incoming requests.
- Detect application exceptions.
- Identify slow dependencies.
- Analyze failed requests.
- Monitor response times.
- Investigate production issues.
- Understand application behavior.

## 3. Important Features

### 3.1 Request Monitoring

Tracks incoming requests handled by an application.

Example information:

- Request URL
- HTTP method
- Response status code
- Request duration
- Success or failure

### 3.2 Exception Tracking

Collects information about application exceptions.

Example:

```text
System.NullReferenceException
```

This helps developers investigate application failures.

### 3.3 Dependency Tracking

Tracks calls made by an application to external services.

Examples:

- SQL Server queries
- HTTP API calls
- External services
- Supported messaging systems

### 3.4 Application Performance Monitoring

Helps identify:

- Slow requests
- High response times
- Failed dependencies
- Application bottlenecks
- Performance trends

### 3.5 Availability Monitoring

Availability tests can periodically check whether an application endpoint is reachable and responding as expected.

## 4. Application Insights Architecture

```text
       ASP.NET Core Application
                 |
                 v
       Application Instrumentation
                 |
                 v
          Telemetry Data
                 |
                 v
        Azure Application Insights
                 |
        +--------+--------+
        |        |        |
      Requests Exceptions Dependencies
        |        |        |
        +--------+--------+
                 |
                 v
         Azure Monitor
                 |
                 v
        Dashboard and Alerts
```

The exact collection method depends on the instrumentation and Azure configuration.

## 5. Application Insights for .NET

Application Insights can be integrated into ASP.NET Core applications using the supported Application Insights SDK.

A common NuGet package is:

```bash
dotnet add package Microsoft.ApplicationInsights.AspNetCore
```

For an ASP.NET Core application, telemetry can be configured in `Program.cs`.

Example:

```csharp
var builder = WebApplication.CreateBuilder(args);

builder.Services.AddApplicationInsightsTelemetry();

builder.Services.AddControllersWithViews();

var app = builder.Build();

app.UseHttpsRedirection();

app.UseStaticFiles();

app.UseRouting();

app.MapDefaultControllerRoute();

app.Run();
```

This is a simplified example. Add the relevant services and middleware required by your application.

## 6. Application Insights Connection Configuration

Application Insights commonly uses a Connection String to identify the telemetry destination.

Example configuration:

```json
{
  "ApplicationInsights": {
    "ConnectionString": "YOUR_APPLICATION_INSIGHTS_CONNECTION_STRING"
  }
}
```

Configure the connection string securely using an appropriate configuration provider or environment variable.

Do not commit real connection strings, credentials, or other secrets to a public GitHub repository.

## 7. Important Application Insights Data

Application Insights provides telemetry tables that can be queried through its supported query interface.

Common tables include:

| Table | Purpose |
|---|---|
| AppRequests | Incoming application requests |
| AppExceptions | Application exceptions |
| AppDependencies | External dependency calls |
| AppTraces | Trace messages |
| AppMetrics | Application metrics |

The available tables and fields depend on the telemetry configuration and schema.

## 8. KQL Examples

KQL is used to investigate Application Insights telemetry.

### Query 1: View Recent Requests

```kusto
AppRequests
| where TimeGenerated > ago(1h)
| project TimeGenerated, Name, Success, DurationMs
| order by TimeGenerated desc
```

### Query 2: Find Failed Requests

```kusto
AppRequests
| where Success == false
| project TimeGenerated, Name, ResultCode, DurationMs
| order by TimeGenerated desc
```

### Query 3: View Application Exceptions

```kusto
AppExceptions
| where TimeGenerated > ago(24h)
| project TimeGenerated, ExceptionType, ProblemId, Message
| order by TimeGenerated desc
```

### Query 4: Find Slow Requests

```kusto
AppRequests
| where DurationMs > 1000
| project TimeGenerated, Name, DurationMs, ResultCode
| order by DurationMs desc
```

These examples assume workspace-based Application Insights telemetry and the corresponding tables are available.

## 9. Application Insights vs Log Analytics

| Application Insights | Log Analytics |
|---|---|
| Focuses on application monitoring | Focuses on log collection and analysis |
| Tracks requests and dependencies | Queries collected log records |
| Tracks application exceptions | Analyzes data from multiple sources |
| Provides application performance insights | Provides centralized log analysis |

Application Insights is part of Azure Monitor and can use a Log Analytics workspace for its underlying log data.

## 10. Real-World DevOps Scenario

Suppose an ASP.NET Core application is deployed to Azure App Service.

Users report that the website is responding slowly.

A DevOps Engineer can:

1. Open Application Insights.
2. Review request duration.
3. Identify slow requests.
4. Check dependency performance.
5. Investigate exceptions.
6. Review relevant logs.
7. Coordinate with developers.
8. Verify performance after the fix.

This helps identify whether the issue is related to application code, database queries, or external dependencies.

## 11. Best Practices

- Enable appropriate application instrumentation.
- Monitor failed requests.
- Track dependency performance.
- Configure useful alerts.
- Protect connection strings.
- Avoid collecting unnecessary sensitive data.
- Use sampling where appropriate.
- Review telemetry ingestion costs.
- Monitor important user journeys.
- Investigate performance trends regularly.

## 12. Common Interview Questions

**Q1. What is Azure Application Insights?**

It is an application performance monitoring feature of Azure Monitor used to track application requests, exceptions, dependencies, and performance.

**Q2. What is APM?**

Application Performance Monitoring is the process of monitoring application performance, availability, and errors.

**Q3. What is dependency tracking?**

It tracks calls made by an application to external services such as databases and APIs.

**Q4. Can Application Insights monitor ASP.NET Core applications?**

Yes. It supports ASP.NET Core instrumentation through its SDK and supported configuration options.

**Q5. What is telemetry?**

Telemetry is data collected from applications and infrastructure to understand their behavior and performance.

**Q6. How would you investigate HTTP 500 errors?**

I would check failed requests, application exceptions, dependency failures, and relevant logs in Application Insights.

**Q7. What is the difference between Azure Monitor and Application Insights?**

Azure Monitor is the overall monitoring platform, while Application Insights focuses on application performance monitoring.

**Q8. What is KQL?**

Kusto Query Language is used to query and analyze telemetry and log data.

## 13. Practical Lab (Future Practice)

In a future Azure lab, we will:

1. Open Azure Portal.
2. Create an Application Insights resource.
3. Connect an ASP.NET Core application.
4. Configure telemetry collection.
5. Generate application requests.
6. Investigate failed requests.
7. Review exceptions and dependencies.
8. Run KQL queries.
9. Create an application performance alert.

Note: Application telemetry ingestion and retention may incur Azure charges. Review pricing and data collection settings before enabling the service.

## Conclusion

Azure Application Insights helps DevOps and development teams monitor application performance and troubleshoot production problems.

It is especially useful for ASP.NET Core applications deployed to Azure.

Understanding Application Insights is an important skill for Azure DevOps Engineers.
