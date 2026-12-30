# ELK Stack Fundamentals

## 1. Introduction

The ELK Stack is a centralized logging and log analytics platform.

ELK stands for:

- Elasticsearch.
- Logstash.
- Kibana.

It helps DevOps Engineers collect, process, store, search, and visualize logs from multiple systems.

## 2. What is the ELK Stack?

The ELK Stack is commonly used for:

- Centralized logging.
- Application monitoring.
- Infrastructure troubleshooting.
- Security event analysis.
- Log searching.
- Operational analytics.

## 3. ELK Stack Architecture

```text
       Application Servers
                |
       Database Servers
                |
       Web Servers
                |
                v
          Log Collection
             (Beats)
                |
                v
            Logstash
       (Processing and Parsing)
                |
                v
          Elasticsearch
         (Storage and Search)
                |
                v
             Kibana
        (Visualization)
                |
                v
            DevOps Team
```

This is a common architecture. Beats can also send data directly to Elasticsearch, and other ingestion pipelines can be used.

## 4. Main Components of ELK

### Elasticsearch

Elasticsearch is a distributed search and analytics engine.

Responsibilities:

- Store log data.
- Index documents.
- Search log records.
- Analyze operational data.
- Support distributed data storage.

### Logstash

Logstash is a data processing pipeline.

Responsibilities:

- Collect data.
- Parse log messages.
- Transform events.
- Filter unwanted information.
- Forward processed data.

### Kibana

Kibana provides a user interface for Elasticsearch.

Responsibilities:

- Search logs.
- Create dashboards.
- Visualize data.
- Analyze application events.
- Investigate operational problems.

## 5. What are Beats?

Beats are lightweight data shippers in the Elastic ecosystem.

They collect data from systems and forward it to supported destinations.

Common Beats include:

| Beat | Purpose |
|---|---|
| Filebeat | Collect log files |
| Metricbeat | Collect system and service metrics |
| Heartbeat | Monitor service availability |
| Packetbeat | Analyze network traffic |
| Winlogbeat | Collect Windows event logs |
| Auditbeat | Collect audit and security-related events |

Beats can send data to Logstash or Elasticsearch, depending on the configuration.

## 6. What is Filebeat?

Filebeat is a lightweight log shipper.

It collects log entries from files and forwards them to a configured destination.

Example log sources:

- Nginx logs.
- Apache logs.
- Application logs.
- Linux system logs.
- Custom application log files.

## 7. What is Elasticsearch Indexing?

Elasticsearch stores data as JSON documents.

Documents are organized into indices.

An index is a logical collection of related documents.

Example:

```json
{
  "timestamp": "2026-12-30T10:00:00Z",
  "application": "payment-service",
  "level": "ERROR",
  "message": "Database connection failed",
  "environment": "production"
}
```

Elasticsearch indexes document fields to support searching and analysis.

## 8. What is a Shard?

A shard is a unit of an Elasticsearch index.

Elasticsearch distributes index data across shards.

Types:

- Primary shard.
- Replica shard.

### Primary Shard

Stores the primary portion of index data.

### Replica Shard

Provides redundant copies of primary shard data and can improve search capacity.

## 9. What is an Elasticsearch Cluster?

An Elasticsearch cluster is a group of connected Elasticsearch nodes working together.

Important concepts:

- Cluster.
- Node.
- Index.
- Document.
- Shard.
- Replica.

These concepts help Elasticsearch distribute data and workloads.

## 10. What is Logstash Pipeline?

A Logstash pipeline generally has three stages:

1. Input.
2. Filter.
3. Output.

Example:

```text
       Input
         |
         v
       Filter
         |
         v
       Output
```

### Input

Receives data from different sources.

Examples:

- File.
- Beats.
- TCP.
- HTTP.

### Filter

Processes and transforms incoming events.

Examples:

- Grok.
- Date.
- Mutate.
- JSON.

### Output

Sends processed events to destinations.

Examples:

- Elasticsearch.
- File.
- Other supported outputs.

## 11. Example Logstash Configuration

```ruby
input {
  beats {
    port => 5044
  }
}

filter {
  if [message] =~ /ERROR/ {
    mutate {
      add_field => {
        "severity" => "high"
      }
    }
  }
}

output {
  elasticsearch {
    hosts => ["http://elasticsearch:9200"]
    index => "application-logs-%{+YYYY.MM.dd}"
  }
}
```

This example receives Beats events, adds a field to matching error messages, and sends events to Elasticsearch.

For production, configure authentication, TLS, and secure credentials.

## 12. What is Grok?

Grok is a Logstash filter used to parse unstructured log messages into structured fields.

Example:

```text
192.168.1.10 - - [30/Dec/2026:10:00:00 +0000] "GET /api/users HTTP/1.1" 200 512
```

Grok can extract:

- Client IP.
- HTTP method.
- Request path.
- HTTP status.
- Response size.
- Timestamp.

Structured fields make log searching and analysis easier.

## 13. What is Kibana?

Kibana is the visualization and exploration interface for Elasticsearch data.

It supports:

- Discover for searching documents.
- Dashboards for visualization.
- Visualizations for data analysis.
- Alerts and other observability features.
- Data views for accessing indexed data.

## 14. Search Logs in Kibana

Kibana provides KQL (Kibana Query Language) for filtering data in supported search interfaces.

Example:

```text
level: ERROR
```

Search for a specific application:

```text
application: "payment-service"
```

Search for production errors:

```text
environment: "production" AND level: "ERROR"
```

KQL is a filtering language, not the same as Elasticsearch Query DSL.

## 15. ELK Stack Use Cases

Common real-world use cases:

### Application Monitoring

Analyze application errors and request logs.

### Infrastructure Monitoring

Investigate server and operating system events.

### Security Monitoring

Analyze authentication and security-related events.

### Troubleshooting

Find errors across distributed applications.

### Audit Analysis

Search historical events for investigation and compliance purposes.

## 16. ELK Stack vs Grafana Loki

| Feature | ELK Stack | Grafana Loki |
|---|---|---|
| Main purpose | Search and analyze logs | Aggregate and query logs |
| Indexing | Full-text and field indexing | Label-based indexing |
| Query language | KQL / Elasticsearch Query DSL | LogQL |
| Visualization | Kibana | Grafana |
| Log processing | Logstash and other ingest pipelines | Alloy, Fluent Bit, and other collectors |
| Common use | Advanced log search and analytics | Label-based centralized logging |

The right solution depends on search requirements, scale, operational complexity, and cost.

## 17. ELK Stack Security Best Practices

- Enable authentication.
- Use TLS for communication.
- Apply role-based access control.
- Protect Elasticsearch endpoints.
- Restrict access to Kibana.
- Secure Logstash pipelines.
- Avoid storing passwords and secrets in logs.
- Configure index lifecycle management.
- Monitor cluster health.
- Apply suitable retention policies.
- Keep components updated.

## 18. Common ELK Stack Problems

| Problem | Possible Cause | Solution |
|---|---|---|
| Logs not appearing | Filebeat or Logstash issue | Check ingestion pipeline |
| Elasticsearch unavailable | Service or cluster issue | Check cluster health |
| Parsing failure | Incorrect Grok pattern | Test and correct the pattern |
| Kibana connection error | Incorrect Elasticsearch configuration | Verify connectivity |
| High storage usage | Excessive log retention | Configure lifecycle policies |
| Slow searches | Expensive queries or cluster load | Optimize queries and resources |

## 19. Useful ELK Stack API Examples

Check Elasticsearch health:

```bash
curl http://localhost:9200/_cluster/health?pretty
```

List indices:

```bash
curl http://localhost:9200/_cat/indices?v
```

Check Elasticsearch nodes:

```bash
curl http://localhost:9200/_cat/nodes?v
```

These examples assume a local development setup without authentication. Production clusters generally require authentication and HTTPS.

## 20. Interview Questions

**Q1. What is the ELK Stack?**

ELK stands for Elasticsearch, Logstash, and Kibana. It is used for centralized logging and log analytics.

**Q2. What is Elasticsearch?**

Elasticsearch is a distributed search and analytics engine.

**Q3. What is Logstash?**

Logstash is a data processing pipeline used to collect, transform, and forward data.

**Q4. What is Kibana?**

Kibana is a user interface for searching, analyzing, and visualizing Elasticsearch data.

**Q5. What is Filebeat?**

Filebeat is a lightweight log shipper that collects log files and forwards them to a destination.

**Q6. What is a Grok filter?**

Grok extracts structured fields from unstructured log messages.

**Q7. What is an Elasticsearch shard?**

A shard is a unit of an Elasticsearch index used to distribute data and workloads.

**Q8. What is the difference between a primary shard and a replica shard?**

A primary shard stores the primary data partition, while a replica provides a redundant copy.

**Q9. What are the three main stages of a Logstash pipeline?**

Input, Filter, and Output.

**Q10. Why is the ELK Stack useful in DevOps?**

It centralizes logs and makes troubleshooting, monitoring, and operational analysis easier.

## 21. Conclusion

The ELK Stack provides a powerful centralized logging and analytics solution.

Elasticsearch stores and searches logs, Logstash processes data, and Kibana provides visualization.

Together, these components help DevOps teams investigate production issues and understand application behavior.
