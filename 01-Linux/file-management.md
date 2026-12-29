
# Linux File Management Commands

File management is an essential Linux skill for DevOps Engineers. It is used to manage application files, configuration files, deployment directories, and logs.

## 1. pwd – Print Working Directory

**Purpose:** Displays the current working directory.

```bash
pwd
```

**Example Output:**
```text
/home/niraj
```

## 2. ls – List Files and Directories

**Purpose:** Lists files and directories.

```bash
ls
ls -l
ls -la
ls -lh
```

## 3. cd – Change Directory

**Purpose:** Navigate between directories.

```bash
cd /home/niraj
cd ..
cd ~
```

## 4. mkdir – Create Directory

**Purpose:** Creates a new directory.

```bash
mkdir devops
mkdir -p devops/linux/day1
```

## 5. touch – Create Empty File

**Purpose:** Creates an empty file.

```bash
touch notes.txt
```

## 6. cat – Display File Content

**Purpose:** Displays file contents.

```bash
cat notes.txt
```

## 7. cp – Copy Files

**Purpose:** Copies files and directories.

```bash
cp notes.txt backup.txt
cp -r project project-backup
```

## 8. mv – Move or Rename Files

**Purpose:** Moves or renames files.

```bash
mv notes.txt linux-notes.txt
mv linux-notes.txt /tmp/
```

## 9. rm – Remove Files

**Purpose:** Deletes files.

```bash
rm notes.txt
rm -r old-folder
```

**Warning:** Be careful when using `rm`. Deleted files may not be recoverable.

## 10. find – Search Files

**Purpose:** Searches for files and directories.

```bash
find . -name "*.txt"
```

## 11. file – Identify File Type

**Purpose:** Displays the type of a file.

```bash
file notes.txt
```

## 12. stat – Display File Information

**Purpose:** Displays detailed file information.

```bash
stat notes.txt
```

## 13. head – Display First Lines

**Purpose:** Displays the first lines of a file.

```bash
head notes.txt
head -n 5 notes.txt
```

## 14. tail – Display Last Lines

**Purpose:** Displays the last lines of a file.

```bash
tail notes.txt
tail -n 5 notes.txt
```

## 15. wc – Word Count

**Purpose:** Counts lines, words, and characters.

```bash
wc notes.txt
wc -l notes.txt
```

## DevOps Real-World Usage

- Creating application directories.
- Managing deployment files.
- Copying configuration backups.
- Searching application logs.
- Checking file sizes and metadata.
- Managing server log files.

## Practical Exercises

1. Create a directory named `devops-lab`.
2. Inside it, create a directory named `logs`.
3. Create a file named `application.log`.
4. Add some text to the file.
5. Display the file contents.
6. Copy the file to `backup.log`.
7. Rename `backup.log` to `application-backup.log`.
8. Display file information using `stat`.
9. Count the lines using `wc -l`.
10. List all files using `ls -lah`.

## Interview Questions

**Q1. What is the difference between `cp` and `mv`?**

`cp` copies files, whereas `mv` moves or renames files.

**Q2. What is the purpose of `mkdir -p`?**

It creates parent directories when they do not exist.

**Q3. What is the difference between `head` and `tail`?**

`head` displays the beginning of a file, while `tail` displays its end.

**Q4. How do you search for a file in Linux?**

Using the `find` command.

**Q5. How do you check file information?**

Using the `stat` command.
