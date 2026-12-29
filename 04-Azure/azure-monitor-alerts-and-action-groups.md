# Azure Monitor Alerts and Action Groups

## 1. What Are Azure Monitor Alerts?

Azure Monitor Alerts are used to detect important conditions in Azure resources and notify responsible teams.

Alerts help DevOps engineers identify problems before they cause major business impact.

Examples:

- High CPU utilization
- Low available memory
- Application failures
- VM availability problems
- High response time
- Unexpected resource activity

## 2. Why Are Alerts Important?

Without alerts, engineers may need to continuously check monitoring dashboards.

Alerts help teams:

- Detect problems automatically.
- Reduce incident detection time.
- Respond to production failures.
- Monitor critical resources.
- Improve application availability.
- Automate incident notifications.

## 3. Types of Azure Monitor Alerts

Azure Monitor supports different alert types.

### 3.1 Metric Alerts

Metric alerts evaluate numerical measurements from Azure resources.

Examples:

- CPU percentage greater than 80%.
- Network traffic above a threshold.
- High application response time.

Example condition:

```text
Resource: Azure Virtual Machine
Metric: Percentage CPU
Condition: Greater than 80%
Evaluation Period: 5 minutes
```

This is an illustrative configuration.

### 3.2 Log Search Alerts

Log search alerts evaluate the results of a Log Analytics query.

Example:

Detect failed application requests using KQL.

```kusto
AppRequests
| where TimeGenerated > ago(5m)
| where Success == false
| summarize FailedRequests = count()
```

The table and column names depend on the telemetry schema available in the workspace.

### 3.3 Activity Log Alerts

Activity Log Alerts monitor events related to Azure resource operations and subscription activities.

Examples:

- Virtual machine stopped.
- Resource deleted.
- Resource configuration changed.
- Administrative operation failed.

### 3.4 Service Health Alerts

Service Health Alerts notify users about relevant Azure service incidents, planned maintenance, and health advisories affecting their configured scope.

## 4. What Is an Action Group?

An Action Group defines the actions Azure Monitor performs when an alert is triggered.

It can send notifications or initiate supported automated actions.

Examples:

- Email notifications
- SMS notifications
- Voice notifications
- Webhook calls
- Azure Functions
- Logic Apps
- Automation Runbooks

Available actions depend on the supported action type and configuration.

## 5. Alert Architecture

```text
       Azure Resource
              |
              v
       Azure Monitor
              |
              v
        Alert Rule
              |
       Condition Met?
              |
              v
         Action Group
              |
       +------+------+
       |      |      |
     Email   SMS   Webhook
       |      |      |
       +------+------+
              |
        DevOps Team
```

## 6. Example: High CPU Alert

Suppose an Azure VM is running a production application.

The DevOps team wants to receive an email when CPU utilization remains high.

Example configuration:

| Setting | Value |
|---|---|
| Resource | Azure Virtual Machine |
| Signal | Percentage CPU |
| Operator | Greater than |
| Threshold | 80% |
| Evaluation frequency | 1 minute |
| Action | Email notification |

These values are examples. Actual evaluation settings depend on the selected alert configuration.

Expected behavior:

1. Azure Monitor evaluates the CPU metric.
2. The configured alert condition is met.
3. The alert rule changes state.
4. The associated Action Group is invoked.
5. The responsible engineer receives a notification.

## 7. Azure CLI Example: Create an Action Group

Azure CLI can be used to create an Action Group.

Example:

```bash
az monitor action-group create \
  --resource-group DevOps-Practice-RG \
  --name DevOpsActionGroup \
  --short-name DevOps \
  --action email DevOpsEmail niraj@example.com
```

Replace `niraj@example.com` with your actual notification email address before running the command.

## 8. Azure CLI Example: Create a Metric Alert

Example:

```bash
az monitor metrics alert create \
  --name HighCPUAlert \
  --resource-group DevOps-Practice-RG \
  --scopes "/subscriptions/SUBSCRIPTION_ID/resourceGroups/DevOps-Practice-RG/providers/Microsoft.Compute/virtualMachines/VM_NAME" \
  --condition "avg Percentage CPU > 80" \
  --description "Alert when VM CPU utilization exceeds 80 percent" \
  --evaluation-frequency 1m \
  --window-size 5m \
  --action ACTION_GROUP_ID
```

Replace:

- `SUBSCRIPTION_ID` with the actual subscription ID.
- `VM_NAME` with the actual virtual machine name.
- `ACTION_GROUP_ID` with the Action Group resource ID.

The example assumes the selected VM exposes the Percentage CPU metric and the configured alert parameters are supported.

## 9. What Is Alert Severity?

Azure Monitor alert rules can be assigned severity levels.

| Severity | Description |
|---|---|
| Sev 0 | Critical |
| Sev 1 | Error |
| Sev 2 | Warning |
| Sev 3 | Informational |
| Sev 4 | Verbose |

Severity indicates the importance of an alert. It should reflect the operational impact and response requirements.

## 10. Alert Best Practices

- Configure alerts for business-critical resources.
- Avoid unnecessary notifications.
- Set meaningful thresholds.
- Use Action Groups for notification management.
- Test notification delivery.
- Define alert ownership.
- Review alert conditions regularly.
- Use severity levels consistently.
- Monitor alert costs where applicable.
- Document incident response procedures.

## 11. Common Interview Questions

**Q1. What are Azure Monitor Alerts?**

They detect configured conditions in Azure monitoring data and notify or trigger actions when those conditions are met.

**Q2. What is an Action Group?**

An Action Group defines notification and automation actions that run when an associated alert is triggered.

**Q3. What is a Metric Alert?**

A Metric Alert evaluates numerical measurements against configured conditions.

**Q4. What is a Log Search Alert?**

It evaluates a Log Analytics query and can trigger when the configured result condition is met.

**Q5. What is an Activity Log Alert?**

It detects selected Azure subscription or resource management events.

**Q6. What happens when a CPU alert is triggered?**

Azure Monitor evaluates the configured condition and invokes the associated Action Group when the alert rule fires.

**Q7. Can Azure Monitor send email notifications?**

Yes. Email notifications can be configured through an Action Group.

**Q8. How do you avoid alert fatigue?**

Use meaningful thresholds, remove duplicate alerts, configure appropriate evaluation periods, and prioritize alerts based on business impact.

## 12. Practical Lab (Future Practice)

In a future Azure lab, we will:

1. Open Azure Portal.
2. Select an Azure VM or another supported resource.
3. Create a metric alert rule.
4. Configure an Action Group.
5. Add an email notification.
6. Test alert delivery.
7. Review alert history.
8. Understand alert states.

Note: Creating alert rules and using certain notification or monitoring features may incur charges. Check the current Azure pricing before enabling them.

## Conclusion

Azure Monitor Alerts help DevOps engineers detect production issues automatically.

Action Groups define how teams are notified or how supported automation actions are triggered.

Together, they improve incident response and cloud infrastructure reliability.
