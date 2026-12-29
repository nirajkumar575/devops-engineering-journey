
# Linux Process Management

Process management is an important Linux administration skill used to monitor, manage, and troubleshoot running applications and services.

## 1. What is a Process?

A process is a running instance of a program in Linux.

Every process has a unique Process ID (PID).

## 2. ps – Process Status

**Purpose:** Displays running processes.

```bash
ps
ps aux
ps -ef
```

## 3. top – Process Monitoring

**Purpose:** Displays real-time system process information, CPU usage, and memory usage.

```bash
top
```

Press `q` to exit.

## 4. htop – Interactive Process Monitoring

**Purpose:** Provides an interactive process monitoring interface.

```bash
htop
```

Install if required:

```bash
sudo apt update
sudo apt install htop
```

## 5. pidof – Find Process ID

**Purpose:** Finds the PID of a running program.

```bash
pidof bash
```

## 6. pgrep – Search Process

**Purpose:** Searches for processes by name.

```bash
pgrep nginx
pgrep -a bash
```

## 7. kill – Terminate a Process

**Purpose:** Sends a signal to a process.

```bash
kill PID
kill -15 PID
kill -9 PID
```

Note:
- `kill -15` requests graceful termination.
- `kill -9` forces termination.

Use `kill -9` only when necessary.

## 8. killall – Terminate Processes by Name

**Purpose:** Sends a signal to processes matching a name.

```bash
killall process_name
```

## 9. jobs – Display Background Jobs

**Purpose:** Displays jobs running in the current shell.

```bash
jobs
```

## 10. bg – Resume a Job in Background

**Purpose:** Runs a stopped job in the background.

```bash
bg
```

## 11. fg – Bring Job to Foreground

**Purpose:** Brings a background job into the foreground.

```bash
fg
```

## 12. nohup – Run Process After Logout

**Purpose:** Runs a command that continues after terminal logout.

```bash
nohup ./deploy.sh &
```

## 13. systemctl – Manage System Services

**Purpose:** Controls system services managed by systemd.

```bash
systemctl status ssh
sudo systemctl start ssh
sudo systemctl stop ssh
sudo systemctl restart ssh
sudo systemctl enable ssh
```

Note: WSL environments may not have systemd enabled. Check availability before using systemctl.

## 14. free – Memory Usage

**Purpose:** Displays RAM and swap usage.

```bash
free -h
```

## 15. uptime – System Uptime

**Purpose:** Displays how long the system has been running and system load averages.

```bash
uptime
```

## DevOps Real-World Usage

- Monitoring application processes.
- Troubleshooting high CPU usage.
- Checking memory consumption.
- Restarting application services.
- Managing background deployment scripts.
- Troubleshooting server performance issues.

## Practical Exercises

1. Display running processes using `ps aux`.
2. Check real-time processes using `top`.
3. Find the PID of your Bash process.
4. Check RAM usage using `free -h`.
5. Check system uptime.
6. Run a background process.
7. Display background jobs.
8. Terminate your test process safely.

## Interview Questions

**Q1. What is a process in Linux?**

A process is an executing instance of a program.

**Q2. What is PID?**

PID is a unique Process ID assigned to each process.

**Q3. What is the difference between ps and top?**

`ps` displays a process snapshot, while `top` provides continuously updated process information.

**Q4. What is the difference between kill -15 and kill -9?**

Signal 15 requests graceful termination; signal 9 forces termination.

**Q5. What is systemctl?**

systemctl is used to manage systemd services.

**Q6. How do you check RAM usage in Linux?**

Using `free -h`.
