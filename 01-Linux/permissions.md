
# Linux File Permissions

Linux file permissions control who can read, write, and execute files and directories.

They are essential for Linux administration, server security, and DevOps operations.

## 1. Permission Types

| Permission | Symbol | Numeric Value |
|---|---|---|
| Read | r | 4 |
| Write | w | 2 |
| Execute | x | 1 |
| No Permission | - | 0 |

## 2. Permission Categories

Linux permissions are divided into three categories:

- Owner (u): File owner
- Group (g): Group members
- Others (o): All other users

## 3. ls -l

**Purpose:** Displays file permissions and ownership.

```bash
ls -l
```

Example:

```text
-rwxr-xr-- 1 niraj devops 120 Dec 29 deploy.sh
```

## 4. chmod

**Purpose:** Changes file permissions.

### Numeric Permissions

```bash
chmod 755 deploy.sh
chmod 644 config.txt
chmod 700 private.sh
chmod 600 secret.txt
```

### Symbolic Permissions

```bash
chmod u+x deploy.sh
chmod g+w deploy.sh
chmod o-r secret.txt
chmod a+r notes.txt
```

## 5. chown

**Purpose:** Changes file ownership.

```bash
sudo chown rahul deploy.sh
sudo chown rahul:developers deploy.sh
```

## 6. chgrp

**Purpose:** Changes group ownership.

```bash
sudo chgrp developers deploy.sh
```

## 7. umask

**Purpose:** Controls default permissions for newly created files and directories.

```bash
umask
umask 022
```

## 8. Special Permissions

### SUID

Runs an executable with the file owner's effective permissions.

```bash
chmod u+s program
```

### SGID

For directories, new files inherit the directory's group ownership.

```bash
chmod g+s shared-folder
```

### Sticky Bit

Prevents ordinary users from deleting other users' files in a shared directory.

```bash
chmod +t shared-folder
```

## 9. Common Permission Values

| Permission | Meaning |
|---|---|
| 777 | Everyone can read, write and execute |
| 755 | Owner has full access; others read and execute |
| 700 | Only owner has full access |
| 644 | Owner can read/write; others can read |
| 600 | Only owner can read/write |
| 750 | Owner full; group read/execute; others no access |

## DevOps Real-World Usage

- Securing application configuration files.
- Managing deployment script permissions.
- Controlling developer access.
- Protecting sensitive files.
- Managing shared deployment directories.
- Securing Linux production servers.

## Practical Exercises

1. Create a file named deploy.sh.
2. Check its permissions using ls -l.
3. Set permissions to 755.
4. Remove execute permission from others.
5. Change file ownership.
6. Create a shared directory.
7. Apply SGID permission to the directory.
8. Verify permissions using ls -ld.

## Interview Questions

**Q1. What is chmod?**

chmod is used to change file and directory permissions.

**Q2. What does chmod 755 mean?**

Owner has read, write and execute permissions. Group and others have read and execute permissions.

**Q3. What does chmod 644 mean?**

Owner has read and write permissions. Group and others have read-only permissions.

**Q4. What is the difference between chmod and chown?**

chmod changes permissions, whereas chown changes ownership.

**Q5. What is SGID?**

SGID on a directory allows newly created files and subdirectories to inherit its group ownership.

**Q6. Why should chmod 777 be avoided on production servers?**

It gives everyone read, write and execute permissions, creating security risks.
