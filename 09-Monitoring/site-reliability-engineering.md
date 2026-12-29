# Site Reliability Engineering (SRE)

## 1. What is SRE?

SRE stands for Site Reliability Engineering.

It is an engineering discipline that applies software engineering principles to IT operations.

SRE focuses on building reliable, scalable, and efficient systems.

## 2. Why Do We Need SRE?

SRE helps organizations:

1. Improve application availability.
2. Reduce production incidents.
3. Automate repetitive operational tasks.
4. Improve system performance.
5. Manage infrastructure reliability.
6. Reduce manual operational work.
7. Improve incident response.

## 3. SRE vs DevOps

DevOps is a set of practices and cultural principles that improve collaboration between development and operations.

SRE is an engineering approach to implementing reliability through automation, measurement, and operational practices.

| DevOps | SRE |
|---|---|
| Focuses on collaboration and delivery | Focuses on reliability engineering |
| Encourages automation | Uses automation to reduce operational toil |
| Improves software delivery | Measures and improves service reliability |
| Promotes shared responsibility | Defines reliability objectives |

SRE is often considered one practical implementation of DevOps principles.

## 4. What is an SLI?

SLI stands for Service Level Indicator.

It is a measurable value that represents service performance or reliability.

Examples:

- Availability percentage.
- Successful request rate.
- API latency.
- Error rate.

## 5. What is an SLO?

SLO stands for Service Level Objective.

It defines a target for an SLI over a specified period.

Example:

An application should maintain 99.9% availability over 30 days.

## 6. What is an SLA?

SLA stands for Service Level Agreement.

It is a formal agreement between a service provider and a customer that defines expected service levels.

It may include consequences if agreed commitments are not met.

## 7. What is Error Budget?

An Error Budget is the amount of unreliability allowed by an SLO.

Example:

If an availability SLO is 99.9%, the error budget is 0.1% of the measurement period.

For a 30-day period:

```text
Total time = 30 × 24 × 60 = 43,200 minutes

Error Budget = 0.1% × 43,200

             = 43.2 minutes
```

This means the service has an error budget of 43.2 minutes for that period, assuming the SLO is measured using availability over the entire period.

## 8. What is Toil?

Toil is repetitive, manual, automatable operational work that does not provide lasting value.

Examples:

- Manually restarting failed services.
- Repeatedly creating user accounts.
- Manually checking server status.
- Performing repetitive deployment tasks.

SRE teams aim to reduce toil through automation.

## 9. What is Incident Management?

Incident Management is the process of identifying, responding to, resolving, and learning from service disruptions.

Typical incident management stages:

1. Detection.
2. Notification.
3. Investigation.
4. Mitigation.
5. Recovery.
6. Post-incident review.

## 10. What is a Postmortem?

A Postmortem is a review conducted after an incident.

It helps teams understand:

- What happened?
- What was the impact?
- What caused the incident?
- How was it resolved?
- What improvements are needed?

A good postmortem is blameless and focuses on system improvements rather than blaming individuals.

## 11. Important SRE Tools

| Tool | Purpose |
|---|---|
| Prometheus | Metrics monitoring |
| Grafana | Dashboards and visualization |
| Alertmanager | Alert management |
| Loki | Log aggregation |
| Jaeger | Distributed tracing |
| Kubernetes | Container orchestration |
| Terraform | Infrastructure as Code |

## 12. SRE Best Practices

1. Define measurable SLOs.
2. Monitor important SLIs.
3. Track error budgets.
4. Automate repetitive tasks.
5. Reduce operational toil.
6. Prepare incident response procedures.
7. Conduct blameless postmortems.
8. Monitor application reliability continuously.

## 13. Interview Questions

**Q1. What is SRE?**

SRE is an engineering discipline that applies software engineering principles to operations and system reliability.

**Q2. What is the difference between DevOps and SRE?**

DevOps emphasizes collaboration and continuous delivery. SRE focuses on achieving measurable reliability through engineering and automation.

**Q3. What is an SLI?**

An SLI is a measurable indicator of service performance or reliability.

**Q4. What is an SLO?**

An SLO is a target value for an SLI over a defined period.

**Q5. What is an SLA?**

An SLA is a formal agreement defining expected service levels.

**Q6. What is an Error Budget?**

An Error Budget is the allowed amount of unreliability under an SLO.

**Q7. What is Toil?**

Toil is repetitive operational work that can often be automated.

**Q8. What is a Blameless Postmortem?**

It is an incident review that focuses on identifying system improvements instead of blaming individuals.

## 14. Practical Lab (For Future Practice)

1. Define an availability SLI for a sample application.
2. Set a 99.9% availability SLO.
3. Calculate the monthly error budget.
4. Configure Prometheus monitoring.
5. Create an availability alert.
6. Simulate an application failure.
7. Record the incident timeline.
8. Write a blameless postmortem.
9. Identify automation opportunities.

## Conclusion

SRE helps DevOps teams build reliable and scalable applications. Understanding SLIs, SLOs, SLAs, error budgets, incident management, and automation is valuable for modern DevOps and cloud engineering roles.
