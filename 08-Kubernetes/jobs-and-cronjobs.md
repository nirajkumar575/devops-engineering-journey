# Kubernetes Jobs and CronJobs

## 1. Introduction

Kubernetes Jobs and CronJobs are used to run tasks that need to complete instead of running continuously.

Examples include:

- Database backups.
- Data processing.
- Report generation.
- Database migrations.
- Scheduled cleanup tasks.

## 2. What is a Kubernetes Job?

A Job creates one or more Pods and ensures that a specified task completes successfully.

Unlike a Deployment, which manages continuously running applications, a Job manages tasks that should finish.

### Example Use Cases

- Run a database migration.
- Generate a report.
- Process a batch of files.
- Perform a one-time backup.

## 3. Create a Kubernetes Job

Create a file named `job.yaml`:

```yaml
apiVersion: batch/v1
kind: Job
metadata:
  name: hello-job
  namespace: development
spec:
  template:
    spec:
      containers:
        - name: hello
          image: busybox:1.36
          command: ["sh", "-c", "echo Hello from Kubernetes Job"]
      restartPolicy: Never
  backoffLimit: 3
```

Apply the Job:

```bash
kubectl apply -f job.yaml
```

Check the Job:

```bash
kubectl get jobs -n development
```

Check the Pods:

```bash
kubectl get pods -n development
```

View Job logs:

```bash
kubectl logs job/hello-job -n development
```

Expected output:

```text
Hello from Kubernetes Job
```

## 4. Important Job Configuration Fields

| Field | Purpose |
|---|---|
| `completions` | Number of successful completions required |
| `parallelism` | Maximum number of Pods running at once |
| `backoffLimit` | Number of retries before the Job is considered failed |
| `activeDeadlineSeconds` | Maximum time allowed for the Job |
| `restartPolicy` | Pod restart behavior; Jobs use `Never` or `OnFailure` |

## 5. What is a Kubernetes CronJob?

A CronJob creates Jobs automatically according to a schedule.

It is useful for repetitive tasks such as:

- Daily backups.
- Hourly reports.
- Log cleanup.
- Scheduled database maintenance.

## 6. CronJob Schedule Format

Kubernetes CronJobs use the standard five-field cron schedule format.

```text
* * * * *
| | | | |
| | | | +---- Day of week
| | | +------ Month
| | +-------- Day of month
| +---------- Hour
+------------ Minute
```

Examples:

| Schedule | Meaning |
|---|---|
| `*/5 * * * *` | Every 5 minutes |
| `0 * * * *` | Every hour |
| `0 2 * * *` | Every day at 2 AM |
| `0 9 * * 1` | Every Monday at 9 AM |
| `0 0 1 * *` | First day of every month at midnight |

Schedules are interpreted using the CronJob's configured timezone. If no timezone is specified, Kubernetes uses the controller manager's local timezone.

## 7. Create a Kubernetes CronJob

Create a file named `cronjob.yaml`:

```yaml
apiVersion: batch/v1
kind: CronJob
metadata:
  name: hello-cronjob
  namespace: development
spec:
  schedule: "*/5 * * * *"
  timeZone: "Etc/UTC"
  concurrencyPolicy: Forbid
  successfulJobsHistoryLimit: 3
  failedJobsHistoryLimit: 1
  jobTemplate:
    spec:
      template:
        spec:
          containers:
            - name: hello
              image: busybox:1.36
              command: ["sh", "-c", "date; echo Hello from Kubernetes CronJob"]
          restartPolicy: Never
```

This CronJob runs every five minutes.

Apply:

```bash
kubectl apply -f cronjob.yaml
```

Check CronJobs:

```bash
kubectl get cronjobs -n development
```

Check Jobs:

```bash
kubectl get jobs -n development
```

View logs:

```bash
kubectl logs job/<job-name> -n development
```

Replace `<job-name>` with an actual Job name returned by `kubectl get jobs`.

## 8. Important CronJob Configuration

### Schedule

Defines when the Job should run.

### Concurrency Policy

Controls whether multiple Jobs can run simultaneously.

| Policy | Meaning |
|---|---|
| `Allow` | Allows concurrent Jobs |
| `Forbid` | Skips a scheduled run if the previous Job is still running |
| `Replace` | Replaces the currently running Job with the new scheduled Job |

### Job History Limits

- `successfulJobsHistoryLimit`: Number of successful Jobs retained.
- `failedJobsHistoryLimit`: Number of failed Jobs retained.

## 9. Job vs CronJob vs Deployment

| Feature | Job | CronJob | Deployment |
|---|---|---|---|
| Purpose | One-time task | Scheduled task | Continuous application |
| Execution | Until completion | Repeated on schedule | Continuously running |
| Example | Database migration | Daily backup | Web application |
| API Version | batch/v1 | batch/v1 | apps/v1 |

## 10. Useful Kubernetes Commands

List Jobs:

```bash
kubectl get jobs -n development
```

List CronJobs:

```bash
kubectl get cronjobs -n development
```

Describe a Job:

```bash
kubectl describe job hello-job -n development
```

Describe a CronJob:

```bash
kubectl describe cronjob hello-cronjob -n development
```

Delete a Job:

```bash
kubectl delete job hello-job -n development
```

Delete a CronJob:

```bash
kubectl delete cronjob hello-cronjob -n development
```

## 11. Best Practices

- Use appropriate resource requests and limits.
- Configure retry limits.
- Set an appropriate execution deadline.
- Choose the correct concurrency policy.
- Keep Job history under control.
- Store credentials in Kubernetes Secrets rather than directly in YAML.
- Make tasks safe to retry whenever possible.
- Monitor failed Jobs.
- Remember that CronJob scheduling is approximate; it does not guarantee exact execution time or exactly-once execution.

## 12. Common Interview Questions

**Q1. What is a Kubernetes Job?**

A Job creates Pods and ensures that a specified task completes successfully.

**Q2. What is a Kubernetes CronJob?**

A CronJob automatically creates Jobs according to a defined schedule.

**Q3. What is the difference between Job and CronJob?**

A Job runs a task to completion, while a CronJob schedules Jobs to run repeatedly.

**Q4. Can a Job retry a failed task?**

Yes. The `backoffLimit` field controls the number of retries.

**Q5. What does concurrencyPolicy do?**

It controls whether scheduled Jobs can overlap.

**Q6. Can we use CronJobs for database backups?**

Yes. CronJobs can run scheduled backup scripts or commands.

## 13. Practical Lab

1. Create a namespace named `development`.
2. Create a Job that prints a message.
3. Check Job status and logs.
4. Create a CronJob that runs every five minutes.
5. Verify that new Jobs are created.
6. Inspect successful and failed Job history.
7. Delete the test Job and CronJob after practice.

## Conclusion

Kubernetes Jobs are used for tasks that need to complete, while CronJobs automate tasks on a recurring schedule.

Both are important for DevOps automation and production operations.
