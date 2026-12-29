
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
