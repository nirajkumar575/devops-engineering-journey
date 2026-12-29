
# Linux Commands for DevOps Engineers

Linux is one of the most important operating systems used in DevOps, Cloud Computing, and Server Administration.

This document contains essential Linux commands with their purpose, syntax, and practical examples.

## 1. System Information Commands

| Command | Purpose |
|---|---|
| `uname -a` | Display system information |
| `hostname` | Display hostname |
| `whoami` | Display current username |
| `date` | Display current date and time |
| `uptime` | Show system running time |
| `df -h` | Check disk space |
| `free -h` | Check memory usage |

### Practical Examples

```bash
uname -a
hostname
whoami
date
uptime
df -h
free -h
```

## 2. File and Directory Commands

| Command | Purpose |
|---|---|
| `pwd` | Show current directory |
| `ls` | List files and folders |
| `ls -la` | Show all files with details |
| `cd` | Change directory |
| `mkdir` | Create directory |
| `touch` | Create empty file |
| `cp` | Copy files |
| `mv` | Move or rename files |
| `rm` | Remove files |
| `cat` | Display file content |

## 3. User Management Commands

| Command | Purpose |
|---|---|
| `whoami` | Show current user |
| `id` | Display user and group IDs |
| `who` | Show logged-in users |
| `useradd` | Create a user |
| `usermod` | Modify a user |
| `passwd` | Change user password |
| `groupadd` | Create a group |
| `groups` | Display group membership |

## 4. Permission Commands

| Command | Purpose |
|---|---|
| `chmod` | Change file permissions |
| `chown` | Change file ownership |
| `chgrp` | Change group ownership |
| `umask` | Set default permission mask |

## 5. Process Management Commands

| Command | Purpose |
|---|---|
| `ps aux` | Display running processes |
| `top` | Monitor processes |
| `htop` | Interactive process monitoring |
| `kill` | Send signal to a process |
| `jobs` | Display background jobs |
| `systemctl` | Manage system services |

## 6. Networking Commands

| Command | Purpose |
|---|---|
| `ip addr` | Display IP addresses |
| `ping` | Test network connectivity |
| `ss -tuln` | Display listening ports |
| `curl` | Transfer data using URLs |
| `wget` | Download files |
| `ssh` | Connect to remote servers |

## 7. Log Management Commands

| Command | Purpose |
|---|---|
| `tail` | Display last lines of a file |
| `tail -f` | Monitor logs continuously |
| `head` | Display first lines |
| `grep` | Search text patterns |
| `less` | Read large files |
| `journalctl` | View system logs |

## 8. Package Management Commands (Ubuntu)

| Command | Purpose |
|---|---|
| `sudo apt update` | Update package lists |
| `sudo apt upgrade` | Upgrade installed packages |
| `sudo apt install` | Install a package |
| `sudo apt remove` | Remove a package |

## DevOps Practical Importance

Linux commands are essential for:

- Managing cloud servers.
- Troubleshooting application issues.
- Monitoring CPU, RAM, and disk usage.
- Managing users and permissions.
- Analyzing application logs.
- Automating administrative tasks.

## Interview Questions

**Q1. What is Linux?**

Linux is an open-source operating system widely used for servers, cloud computing, and DevOps.

**Q2. What is the difference between `df -h` and `du -sh`?**

`df -h` displays filesystem disk usage, whereas `du -sh` displays the size of a specific file or directory.

**Q3. What is the purpose of `grep`?**

It searches for matching text patterns in files or command output.

**Q4. What is the purpose of `sudo`?**

It allows an authorized user to execute commands with elevated privileges.

## Linux Log Management

### What are Linux Logs?

Linux logs are records of system activities, application events, warnings, and errors. They help administrators troubleshoot problems and monitor system health.

### Important Log Directories and Files

| Path | Description |
|---|---|
| `/var/log/` | Main directory for system logs |
| `/var/log/syslog` | General system activity logs (Ubuntu) |
| `/var/log/auth.log` | Authentication and login logs (Ubuntu) |
| `/var/log/kern.log` | Kernel-related logs (Ubuntu) |
| `/var/log/dpkg.log` | Package installation and removal logs |

### Useful Log Management Commands

| Command | Description |
|---|---|
| `ls -lh /var/log/` | List log files with sizes |
| `tail -f /var/log/syslog` | Monitor system logs in real time |
| `tail -n 50 /var/log/syslog` | Display last 50 log lines |
| `grep -i error file.log` | Search for errors |
| `journalctl` | View system journal logs |
| `journalctl -n 50` | Show last 50 journal entries |
| `journalctl -f` | Follow journal logs in real time |
| `dmesg` | Display kernel messages |

### Troubleshooting Examples

```bash
# Search for errors in a log file
grep -i "error" application.log

# Monitor a log file continuously
tail -f application.log

# Display the latest 50 log entries
tail -n 50 application.log

# View system journal logs
journalctl -n 50

# Check logs for a specific service
journalctl -u ssh
```

### DevOps Use Cases

- Troubleshooting application failures.
- Monitoring server activities.
- Investigating authentication failures.
- Identifying system errors.
- Monitoring services and applications.

### Best Practices

1. Check logs regularly.
2. Search for errors and warnings.
3. Use timestamps to identify when issues occurred.
4. Configure log rotation to prevent excessive disk usage.
5. Never delete important production logs without authorization.

### Interview Questions

**Q1. Where are Linux log files stored?**

Most Linux system logs are stored in `/var/log/`.

**Q2. Which command monitors logs in real time?**

`tail -f`

**Q3. What is journalctl?**

It is a command used to view and analyze logs collected by systemd-journald.

**Q4. How do you search for errors in a log file?**

`grep -i "error" file.log`
