
# Linux User and Group Management

User and Group Management is an important Linux administration skill used by DevOps Engineers to control server access and permissions.

## 1. whoami

**Purpose:** Displays the current logged-in username.

```bash
whoami
```

## 2. id

**Purpose:** Displays user ID (UID), group ID (GID), and group membership.

```bash
id
id niraj
```

## 3. who

**Purpose:** Displays currently logged-in users.

```bash
who
```

## 4. useradd

**Purpose:** Creates a new Linux user.

```bash
sudo useradd -m developer
```

## 5. passwd

**Purpose:** Sets or changes a user's password.

```bash
sudo passwd developer
```

## 6. usermod

**Purpose:** Modifies an existing user account.

```bash
sudo usermod -aG sudo developer
```

**Note:** `-aG` appends the user to a supplementary group without replacing existing supplementary groups.

## 7. groupadd

**Purpose:** Creates a new group.

```bash
sudo groupadd devops
```

## 8. groupdel

**Purpose:** Deletes a group.

```bash
sudo groupdel devops
```

## 9. userdel

**Purpose:** Deletes a user account.

```bash
sudo userdel developer
```

To delete the user and their home directory:

```bash
sudo userdel -r developer
```

## 10. groups

**Purpose:** Displays group membership.

```bash
groups
groups developer
```

## 11. getent

**Purpose:** Retrieves user and group information from system databases.

```bash
getent passwd developer
getent group devops
```

## DevOps Real-World Usage

- Creating developer accounts.
- Managing server access.
- Assigning users to project groups.
- Controlling administrative permissions.
- Managing Linux production servers.

## Practical Exercises

1. Create a group named `developers`.
2. Create a user named `rahul`.
3. Add Rahul to the developers group.
4. Verify Rahul's UID and GID.
5. Check Rahul's group membership.
6. Display group information.

## Interview Questions

**Q1. What is UID?**

UID is a unique numeric identifier assigned to a Linux user.

**Q2. What is GID?**

GID is a numeric identifier assigned to a Linux group.

**Q3. What is the difference between useradd and usermod?**

`useradd` creates a user, whereas `usermod` modifies an existing user.

**Q4. What does -aG mean in usermod?**

It appends a user to supplementary groups without removing existing supplementary group memberships.

**Q5. Why do DevOps Engineers use Linux groups?**

To manage permissions and access for multiple users efficiently.
