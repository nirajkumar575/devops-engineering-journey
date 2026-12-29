
# Linux Shell Scripting (Bash)

Bash scripting is used to automate repetitive Linux administration and DevOps tasks.

## 1. What is Bash?

Bash stands for Bourne Again Shell.

It is a command-line interpreter and scripting language used in Linux.

## 2. Check Bash Version

```bash
bash --version
```

## 3. Create Your First Bash Script

Create a file:

```bash
touch hello.sh
```

Add the following code:

```bash
#!/bin/bash

echo "Hello, DevOps Engineer!"
echo "Welcome to Linux Shell Scripting"
```

## 4. Execute a Bash Script

Give execute permission:

```bash
chmod +x hello.sh
```

Run the script:

```bash
./hello.sh
```

Alternative:

```bash
bash hello.sh
```

## 5. Variables

Variables store values.

```bash
#!/bin/bash

NAME="Niraj"
ROLE="DevOps Engineer"

echo "My name is $NAME"
echo "My goal is to become a $ROLE"
```

## 6. User Input

```bash
#!/bin/bash

echo "Enter your name:"
read NAME

echo "Welcome, $NAME"
```

## 7. Conditional Statements

```bash
#!/bin/bash

read -p "Enter a number: " NUMBER

if [ "$NUMBER" -gt 10 ]; then
    echo "Number is greater than 10"
else
    echo "Number is 10 or less"
fi
```

## 8. Loops

### For Loop

```bash
#!/bin/bash

for i in 1 2 3 4 5
do
    echo "Number: $i"
done
```

### While Loop

```bash
#!/bin/bash

COUNT=1

while [ "$COUNT" -le 5 ]
do
    echo "$COUNT"
    COUNT=$((COUNT + 1))
done
```

## 9. Functions

```bash
#!/bin/bash

greet() {
    echo "Welcome to DevOps Learning"
}

greet
```

## 10. Exit Status

```bash
#!/bin/bash

mkdir test-folder

if [ $? -eq 0 ]; then
    echo "Directory created successfully"
else
    echo "Directory creation failed"
fi
```

## 11. Important Bash Best Practices

- Use meaningful variable names.
- Quote variables when appropriate.
- Validate user inputs.
- Check command exit status.
- Use proper error handling.
- Add comments to scripts.
- Test scripts before production use.

## DevOps Real-World Applications

- Automated backup scripts.
- Application deployment.
- Log monitoring.
- User management automation.
- Disk space monitoring.
- Server health checks.

## Interview Questions

**Q1. What is Bash scripting?**

Bash scripting is a way to automate Linux commands using script files.

**Q2. What is the purpose of #!/bin/bash?**

It specifies Bash as the interpreter for the script.

**Q3. What is a variable?**

A variable stores data that can be used in a script.


# Automated Linux Backup Script

## Project Overview

This project demonstrates how to automate Linux directory backups using Bash scripting.

## Objectives

- Automate directory backups.
- Create timestamp-based backup files.
- Compress backup data.
- Check backup execution status.
- Maintain backup logs.

## Technologies

- Linux Ubuntu
- Bash Shell Scripting
- tar
- date
- gzip

## Backup Script

File: `backup.sh`

```bash
#!/bin/bash

set -Eeuo pipefail

SOURCE_DIR="$HOME/devops-lab"
BACKUP_DIR="$HOME/backups"
LOG_FILE="$BACKUP_DIR/backup.log"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP_DIR"

echo "Starting backup: $(date)" | tee -a "$LOG_FILE"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "ERROR: Source directory not found" | tee -a "$LOG_FILE"
    exit 1
fi

tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"

echo "Backup completed: $BACKUP_FILE" | tee -a "$LOG_FILE"
echo "Backup process finished successfully" | tee -a "$LOG_FILE"
```

## How to Execute

```bash
chmod +x backup.sh
./backup.sh
```

## Verify Backup

```bash
ls -lh ~/backups/
```

## Verify Backup Contents

```bash
tar -tzf ~/backups/backup_*.tar.gz
```

## Real-World DevOps Applications

- Application backup automation.
- Configuration backup.
- Database backup workflows.
- Disaster recovery preparation.
- Scheduled backup using cron.

## Learning Outcomes

- Bash automation.
- Linux directory management.
- Archive and compression.
- Logging and error handling.
- Backup verification.




## 8. Cron Jobs and Task Scheduling

### What is Cron?

Cron is a time-based job scheduler in Linux. It allows administrators to execute commands and scripts automatically at scheduled intervals.

### Common Cron Commands

| Command | Description |
|---|---|
| `crontab -l` | List current user's cron jobs |
| `crontab -e` | Edit cron jobs |
| `crontab -r` | Remove all cron jobs |
| `systemctl status cron` | Check cron service status |

### Cron Syntax

```bash
* * * * * command
```

The five fields represent:

| Field | Meaning |
|---|---|
| 1st `*` | Minute (0–59) |
| 2nd `*` | Hour (0–23) |
| 3rd `*` | Day of month (1–31) |
| 4th `*` | Month (1–12) |
| 5th `*` | Day of week (0–7) |

### Cron Job Examples

```bash
# Run every minute
* * * * * echo "Cron is running" >> ~/cron.log

# Run every day at 2:00 AM
0 2 * * * /home/niraj/devops-lab/backup.sh

# Run every Sunday at midnight
0 0 * * 0 echo "Weekly task executed" >> ~/weekly.log

# Run every hour
0 * * * * echo "Hourly task executed" >> ~/hourly.log
```

### DevOps Use Cases

- Automated application backups.
- Log cleanup and rotation.
- Scheduled health checks.
- Database backup scheduling.
- Automated maintenance tasks.

### Best Practices

1. Use absolute paths in cron jobs.
2. Redirect output to log files.
3. Test scripts manually before scheduling.
4. Avoid scheduling duplicate jobs.
5. Monitor cron execution logs.

### Interview Questions

**Q1. What is Cron in Linux?**

Cron is a time-based job scheduler used to automate repetitive tasks.

**Q2. Which command edits cron jobs?**

`crontab -e`

**Q3. How do you list scheduled cron jobs?**

`crontab -l`

**Q4. What does `0 2 * * *` mean?**

It runs a task every day at 2:00 AM.

**Q4. What is an exit status?**

It indicates whether a command succeeded or failed. Usually 0 means success and non-zero means failure.

**Q5. What is the difference between for and while loops?**

A for loop iterates over a list or range, while a while loop runs as long as a condition remains true.
