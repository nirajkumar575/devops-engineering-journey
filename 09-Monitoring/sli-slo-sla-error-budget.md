# SLI, SLO, SLA and Error Budget

## 1. Introduction

SLI, SLO, SLA, and Error Budget are important concepts in Site Reliability Engineering (SRE).

They help organizations measure service reliability, define availability targets, and balance reliability with software delivery speed.

## 2. What Is SLI?

SLI stands for Service Level Indicator.

An SLI is a measurable metric that indicates how well a service is performing.

Examples:

- Application availability
- Request success rate
- Response time
- Error rate
- Database query latency

Example:

If 9,900 out of 10,000 requests succeed:

SLI = (9,900 / 10,000) × 100

SLI = 99%

This means the application successfully handled 99% of requests.

## 3. What Is SLO?

SLO stands for Service Level Objective.

An SLO is a target value set for an SLI over a defined period.

Example:

An organization defines an availability SLO of 99.9% over 30 days.

This means the service should be available for at least 99.9% of the defined measurement period.

Examples of SLOs:

| SLI | Example SLO |
|---|---|
| Availability | 99.9% |
| Successful requests | 99.95% |
| API response time | 95% of requests under 300 ms |
| Error rate | Less than 0.1% |

These values are illustrative targets, not universal standards.

## 4. What Is SLA?

SLA stands for Service Level Agreement.

An SLA is a formal agreement between a service provider and a customer.

It defines expected service levels and may specify remedies or service credits if agreed targets are not met.

Example:

A cloud provider may offer a 99.9% availability commitment under specific terms and conditions.

### Difference Between SLI, SLO and SLA

| Term | Meaning | Purpose |
|---|---|---|
| SLI | Service Level Indicator | Measures actual performance |
| SLO | Service Level Objective | Defines an internal reliability target |
| SLA | Service Level Agreement | Defines a formal customer commitment |

## 5. What Is an Error Budget?

An Error Budget is the amount of unreliability allowed within an SLO.

It represents how much failure a service can experience while still meeting its reliability objective.

Formula:

Error Budget = 100% - SLO

Example:

If the availability SLO is 99.9%:

Error Budget = 100% - 99.9%

Error Budget = 0.1%

This means 0.1% of the measurement period can be unavailable while still meeting the target.

## 6. Error Budget Calculation

Assume:

- Measurement period: 30 days
- Availability SLO: 99.9%

Total time:

30 × 24 × 60 = 43,200 minutes

Allowed downtime:

43,200 × 0.1 / 100 = 43.2 minutes

Therefore, the error budget is 43.2 minutes in a 30-day period, assuming availability is measured continuously over that period.

## 7. Why Is Error Budget Important?

Error budgets help teams balance reliability and innovation.

If the error budget is healthy:

- Teams can continue planned releases.
- Engineers can introduce new features.
- Teams can experiment with controlled changes.

If the error budget is exhausted:

- Teams may prioritize reliability improvements.
- Risky deployments may be postponed.
- Teams may focus on reducing incidents.
- Additional monitoring and testing may be introduced.

The exact release policy depends on the organization's SRE practices.

## 8. SLI, SLO and Error Budget Example

Consider an e-commerce application.

Business requirement:

- Users should access the website reliably.
- Orders should be processed successfully.
- APIs should respond quickly.

Defined objectives:

| Metric | Target |
|---|---|
| Availability | 99.9% |
| Successful order requests | 99.95% |
| API latency | 95% under 300 ms |

Monitoring tools collect actual performance data.

The SRE team compares measured SLIs with the SLOs and tracks the remaining error budget.

## 9. Prometheus Example

Prometheus can help calculate service availability from metrics.

Example PromQL query:

```promql
sum(rate(http_requests_total{status!~"5.."}[5m]))
/
sum(rate(http_requests_total[5m]))
* 100
```

This calculates the percentage of requests that did not return HTTP 5xx responses, based on the available request metrics.

Note: This is an example success-rate indicator. It is not automatically equivalent to infrastructure uptime or a complete availability SLI.

## 10. Best Practices

- Choose SLIs that represent real user experience.
- Define measurable and realistic SLOs.
- Document customer commitments in SLAs.
- Track error budgets regularly.
- Use monitoring dashboards to measure reliability.
- Review SLO performance over time.
- Use error budgets to guide release decisions.
- Avoid setting unrealistic reliability targets.

## 11. Common Interview Questions

**Q1. What is SLI?**

SLI is a measurable indicator used to evaluate service performance, such as availability, latency, or request success rate.

**Q2. What is SLO?**

SLO is a defined reliability target for an SLI over a specified period.

**Q3. What is SLA?**

SLA is a formal agreement between a service provider and a customer that defines expected service levels and possible consequences if commitments are not met.

**Q4. What is an Error Budget?**

An error budget is the permitted amount of unreliability within a defined SLO.

**Q5. What is the difference between SLI and SLO?**

SLI measures actual service performance, while SLO defines the target performance.

**Q6. If the SLO is 99.9%, what is the error budget?**

The error budget is 0.1% of the measurement period.

**Q7. Why do SRE teams use error budgets?**

They help balance service reliability with development speed and release decisions.

## 12. Practical Lab (Future Practice)

In a future lab, we will:

1. Create an application availability metric.
2. Collect request metrics using Prometheus.
3. Calculate the success rate.
4. Define an SLO.
5. Calculate the error budget.
6. Display reliability metrics in Grafana.

## Conclusion

SLIs measure actual service performance.

SLOs define reliability targets.

SLAs establish formal customer commitments.

Error budgets help teams balance reliability and innovation.

These concepts are fundamental to production DevOps and Site Reliability Engineering.
