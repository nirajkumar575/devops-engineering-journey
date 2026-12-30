# Prometheus Queries and PromQL

## 1. What is PromQL?

PromQL stands for Prometheus Query Language.

It is a powerful query language used to retrieve, filter, calculate, and analyze time-series metrics stored in Prometheus.

DevOps Engineers use PromQL to monitor:

- CPU utilization.
- Memory usage.
- Disk utilization.
- Network traffic.
- HTTP requests.
- Application errors.
- Service availability.
- Request latency.

## 2. Why Do We Use PromQL?

PromQL helps engineers understand system performance and identify operational issues.

Key benefits:

- Query time-series metrics.
- Filter metrics using labels.
- Calculate rates and averages.
- Aggregate metrics across instances.
- Analyze historical metric data.
- Build Grafana dashboards.
- Configure monitoring and alerting rules.

## 3. PromQL Query Structure

A basic PromQL query uses a metric name.

Example:

```promql
up
```

This returns the current availability status of monitored targets.

Another example:

```promql
node_memory_MemAvailable_bytes
```

This returns available memory reported by Node Exporter.

## 4. Metric Selectors

Metric selectors are used to select specific time-series data.

Example:

```promql
up
```

Select all available `up` metrics.

Filter using a label:

```promql
up{job="prometheus"}
```

Select metrics belonging to the Prometheus job.

Multiple label filters:

```promql
up{job="node-exporter", instance="localhost:9100"}
```

Select a specific Node Exporter instance.

## 5. Label Matching Operators

PromQL supports different label matching operators.

| Operator | Meaning |
|---|---|
| `=` | Exact match |
| `!=` | Not equal |
| `=~` | Regular expression match |
| `!~` | Does not match regular expression |

Examples:

Exact match:

```promql
up{job="prometheus"}
```

Not equal:

```promql
up{job!="prometheus"}
```

Regular expression:

```promql
up{job=~"prometheus|node-exporter"}
```

Exclude matching labels:

```promql
up{job!~"test.*"}
```

## 6. Instant Vector

An Instant Vector returns a set of time-series data points at a particular evaluation time.

Example:

```promql
up
```

This returns the latest available sample for each matching series.

## 7. Range Vector

A Range Vector returns a range of samples over a specified time period.

Example:

```promql
up[5m]
```

This selects samples from the last five minutes.

Range vectors are commonly used with functions such as `rate()` and `increase()`.

## 8. Scalar and String

### Scalar

A scalar is a single numeric value.

Example:

```promql
scalar(5)
```

### String

A string is a text value.

Example:

```promql
"Prometheus Monitoring"
```

## 9. PromQL Operators

PromQL supports arithmetic, comparison, and logical/set operators.

### Arithmetic Operators

| Operator | Meaning |
|---|---|
| `+` | Addition |
| `-` | Subtraction |
| `*` | Multiplication |
| `/` | Division |
| `%` | Modulo |
| `^` | Power |

Example:

```promql
node_memory_MemTotal_bytes - node_memory_MemAvailable_bytes
```

Calculates memory used in bytes.

### Comparison Operators

| Operator | Meaning |
|---|---|
| `==` | Equal |
| `!=` | Not equal |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal |
| `<=` | Less than or equal |

Example:

```promql
up == 0
```

Returns targets whose availability value is zero.

### Logical and Set Operators

| Operator | Meaning |
|---|---|
| `and` | Intersection |
| `or` | Union |
| `unless` | Exclusion |

These operators are used to combine time-series selections.

## 10. Important PromQL Functions

### 10.1 rate()

Calculates the average per-second increase of a counter over a specified range.

Example:

```promql
rate(http_requests_total[5m])
```

This calculates the average request rate over the last five minutes.

### 10.2 irate()

Calculates an instant per-second rate using the last two samples in the selected range.

Example:

```promql
irate(http_requests_total[5m])
```

Useful for examining short-term changes in rapidly updated counters.

### 10.3 increase()

Calculates the increase in a counter over a specified range.

Example:

```promql
increase(http_requests_total[1h])
```

This estimates the total increase in HTTP requests over the last hour.

### 10.4 sum()

Calculates the sum of selected time-series values.

Example:

```promql
sum(rate(http_requests_total[5m]))
```

Calculates the total request rate across matching series.

### 10.5 avg()

Calculates the average value.

Example:

```promql
avg(node_load1)
```

Calculates the average one-minute load across matching series.

### 10.6 max()

Returns the maximum value.

Example:

```promql
max(node_memory_MemAvailable_bytes)
```

### 10.7 min()

Returns the minimum value.

Example:

```promql
min(node_memory_MemAvailable_bytes)
```

### 10.8 count()

Counts the number of matching time-series.

Example:

```promql
count(up)
```

## 11. Aggregation Operators

Aggregation operators combine multiple time-series into summarized results.

Important operators:

- sum
- avg
- min
- max
- count
- group
- stddev
- stdvar
- topk
- bottomk
- quantile

### Example: Sum

```promql
sum(rate(http_requests_total[5m]))
```

### Example: Average by Job

```promql
avg by (job) (up)
```

### Example: Group by Instance

```promql
sum by (instance) (rate(http_requests_total[5m]))
```

### Example: Top 5 CPU-consuming processes

```promql
topk(5, process_cpu_seconds_total)
```

This example selects the five largest current values of the metric. It is not a CPU utilization percentage.

## 12. CPU Monitoring Queries

### CPU Idle Time

```promql
rate(node_cpu_seconds_total{mode="idle"}[5m])
```

### CPU Usage Percentage

```promql
100 * (1 - avg by (instance) (
  rate(node_cpu_seconds_total{mode="idle"}[5m])
))
```

This calculates approximate CPU utilization across CPU cores for each instance.

### CPU Usage by Instance

```promql
100 * (1 - avg by (instance) (
  rate(node_cpu_seconds_total{mode="idle"}[5m])
))
```

## 13. Memory Monitoring Queries

### Total Memory

```promql
node_memory_MemTotal_bytes
```

### Available Memory

```promql
node_memory_MemAvailable_bytes
```

### Memory Usage Percentage

```promql
100 * (
  1 -
  node_memory_MemAvailable_bytes
  /
  node_memory_MemTotal_bytes
)
```

### Used Memory in Bytes

```promql
node_memory_MemTotal_bytes - node_memory_MemAvailable_bytes
```

## 14. Disk Monitoring Queries

### Available Disk Space

```promql
node_filesystem_avail_bytes
```

### Total Disk Size

```promql
node_filesystem_size_bytes
```

### Disk Usage Percentage

```promql
100 * (
  1 -
  node_filesystem_avail_bytes
  /
  node_filesystem_size_bytes
)
```

In real monitoring, filter out temporary, pseudo, and read-only filesystems as appropriate.

Example:

```promql
100 * (
  1 -
  node_filesystem_avail_bytes{fstype!~"tmpfs|overlay"}
  /
  node_filesystem_size_bytes{fstype!~"tmpfs|overlay"}
)
```

## 15. Network Monitoring Queries

### Received Network Traffic

```promql
rate(node_network_receive_bytes_total[5m])
```

### Transmitted Network Traffic

```promql
rate(node_network_transmit_bytes_total[5m])
```

These queries calculate average bytes per second.

## 16. Application Monitoring Queries

### Total HTTP Requests

```promql
http_requests_total
```

### Request Rate

```promql
rate(http_requests_total[5m])
```

### Total HTTP Errors

```promql
http_requests_total{status=~"5.."}
```

### HTTP 5xx Error Rate

```promql
sum(rate(http_requests_total{status=~"5.."}[5m]))
```

These application queries require an application that exposes metrics with the corresponding metric names and labels.

## 17. Time Duration Selectors

PromQL supports time duration units.

| Unit | Meaning |
|---|---|
| `s` | Seconds |
| `m` | Minutes |
| `h` | Hours |
| `d` | Days |
| `w` | Weeks |
| `y` | Years |

Examples:

```promql
up[5m]
```

```promql
http_requests_total[1h]
```

```promql
node_cpu_seconds_total[30m]
```

## 18. Offset Modifier

The `offset` modifier allows comparison with metric values from an earlier time.

Example:

```promql
http_requests_total offset 1h
```

This selects the metric from one hour earlier relative to the evaluation time.

It is useful for comparing current and historical performance.

## 19. Subqueries

Subqueries allow a PromQL expression to be evaluated over a range of time.

Example:

```promql
max_over_time(
  rate(http_requests_total[5m])[1h:1m]
)
```

This evaluates the request rate over a one-hour period at one-minute resolution and returns the maximum result.

## 20. PromQL in Grafana

Grafana uses PromQL queries when Prometheus is configured as a data source.

Typical workflow:

1. Add Prometheus as a Grafana data source.
2. Open a dashboard.
3. Add a panel.
4. Select Prometheus as the data source.
5. Enter a PromQL query.
6. Choose a visualization.
7. Save the dashboard.

Common visualizations:

- Time-series graph.
- Gauge.
- Stat panel.
- Table.
- Bar chart.

## 21. Best Practices

- Use `rate()` for counter-based per-second calculations.
- Use `increase()` for counter growth over a time range.
- Avoid unnecessary high-cardinality labels.
- Use meaningful metric labels.
- Select appropriate time windows.
- Filter unwanted series.
- Use recording rules for expensive repeated queries.
- Validate queries before using them in alerts.
- Use Grafana dashboards to visualize important metrics.

## 22. Common PromQL Mistakes

| Mistake | Explanation |
|---|---|
| Applying `rate()` to a Gauge | `rate()` is intended for counters |
| Using an incorrect metric name | The metric may not exist |
| Using the wrong label | No matching series may be returned |
| Ignoring units | Bytes, seconds, and percentages are different |
| Using very short ranges | Insufficient samples may produce no result |
| High-cardinality labels | Can increase memory and storage usage |

## 23. Interview Questions

**Q1. What is PromQL?**

PromQL is the query language used to retrieve and analyze Prometheus time-series metrics.

**Q2. What is the difference between Instant Vector and Range Vector?**

An Instant Vector returns samples at one evaluation time, while a Range Vector returns samples over a specified time interval.

**Q3. What is the purpose of rate()?**

It calculates the average per-second increase of a counter over a specified time range.

**Q4. What is the difference between rate() and increase()?**

`rate()` calculates an average per-second increase, while `increase()` estimates the total increase over the selected time range.

**Q5. What is the purpose of sum() in PromQL?**

It adds values from selected time-series.

**Q6. How do you check whether a target is down?**

```promql
up == 0
```

**Q7. How do you calculate CPU utilization?**

Use the CPU idle-time rate and subtract it from 100 percent.

**Q8. How do you calculate memory utilization?**

Use total memory and available memory to calculate the percentage used.

**Q9. What is the purpose of topk()?**

It returns the top K time-series based on their values.

**Q10. What is the offset modifier?**

It allows queries to select data from an earlier time relative to the evaluation time.

## 24. Conclusion

PromQL is essential for analyzing metrics collected by Prometheus.

It helps DevOps Engineers monitor CPU, memory, disk, network, application performance, and service availability.

A strong understanding of PromQL is important for building Grafana dashboards and configuring effective monitoring alerts.
