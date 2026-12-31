# Linux Shell Scripting Projects

A collection of practical Bash Shell Scripting projects focused on Linux Administration, Automation, Monitoring, and DevOps Engineering.

These projects are developed as part of my DevOps Engineering learning journey.

## About This Repository

The purpose of this repository is to develop practical Linux automation skills using Bash Shell Scripting.

Each project demonstrates real-world Linux administration and automation tasks.

## Projects

| No. | Project | Description |
|---|---|---|
| 01 | Server Health Monitoring | Monitor system health, memory, disk, CPU load, and processes. |
| 02 | Automated Backup | Create timestamped compressed backups of directories. |
| 03 | User Management | Create, delete, and list Linux users. |
| 04 | Log Monitoring | Search system logs for errors, failures, and warnings. |
| 05 | Disk Space Alert | Monitor disk usage and generate threshold-based warnings. |
| 06 | Application Deployment | Automate Git code updates and optional .NET publishing. |

## Project Details

### 01. Server Health Monitoring

**File:** `01-server-health-monitoring.sh`

Features:
- Display hostname and current user.
- Check system uptime.
- Monitor memory usage.
- Display disk usage.
- Check CPU load.
- Display top memory-consuming processes.

Run:

```bash
bash 01-server-health-monitoring.sh
```

### 02. Automated Backup

**File:** `02-automated-backup.sh`

Features:
- Create compressed `.tar.gz` backups.
- Generate timestamp-based backup filenames.
- Check source directory availability.
- Store backups in a dedicated directory.
- Display backup file size.

Run:

```bash
bash 02-automated-backup.sh
```

Custom source directory:

```bash
bash 02-automated-backup.sh /path/to/source
```

### 03. User Management

**File:** `03-user-management.sh`

Features:
- Create Linux users.
- Delete Linux users.
- List existing users.
- Check whether a user already exists.
- Validate usernames.

Run:

```bash
sudo bash 03-user-management.sh
```

Note: User creation and deletion require appropriate Linux privileges. Protected accounts are excluded from deletion.

### 04. Log Monitoring

**File:** `04-log-monitoring.sh`

Features:
- Search logs for ERROR messages.
- Identify FAILED operations.
- Find CRITICAL events.
- Identify WARNING messages.
- Display recent matching entries.
- Count matching log messages.

Run:

```bash
bash 04-log-monitoring.sh
```

Custom log file:

```bash
bash 04-log-monitoring.sh sample.log
```

### 05. Disk Space Alert

**File:** `05-disk-space-alert.sh`

Features:
- Display mounted filesystem information.
- Check root filesystem usage.
- Compare disk usage against an 80% threshold.
- Generate a warning when usage reaches the threshold.

Run:

```bash
bash 05-disk-space-alert.sh
```

### 06. Application Deployment

**File:** `06-application-deployment.sh`

Features:
- Verify Git installation.
- Check application Git repository.
- Pull latest code from the main branch.
- Perform optional .NET publishing when a project is detected.

Run:

```bash
bash 06-application-deployment.sh /path/to/application
```

Note: This learning script updates application code and optionally publishes a .NET application. It does not configure production hosting or restart a running application service.

## Technologies Used

- Linux
- Ubuntu
- Bash Shell Scripting
- Git
- GitHub
- .NET CLI

## How to Use

Clone this repository:

```bash
git clone https://github.com/nirajkumar575/devops-engineering-journey.git
```

Navigate to the project directory:

```bash
cd devops-engineering-journey/01-Linux/shell-scripting
```

Run a script:

```bash
bash 01-server-health-monitoring.sh
```

Check script syntax:

```bash
bash -n script-name.sh
```

## Learning Objectives

Through these projects, I am practicing:

- Linux command-line operations.
- Bash scripting fundamentals.
- Linux user administration.
- File and directory management.
- Backup automation.
- Log analysis.
- Server monitoring.
- Git and GitHub workflows.
- Application deployment automation.

## Future Improvements

- Email alerts for server health issues.
- Automated scheduled backups using Cron.
- Advanced error handling and logging.
- Remote server monitoring using SSH.
- Improved deployment automation.
- Integration with CI/CD pipelines.

## Author

**Niraj Kumar**

GitHub: https://github.com/nirajkumar575

DevOps Engineering Learning Journey

---

*This repository is continuously updated as I learn and practice Linux and DevOps engineering.*
