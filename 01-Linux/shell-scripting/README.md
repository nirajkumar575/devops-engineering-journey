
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

**Q4. What is an exit status?**

It indicates whether a command succeeded or failed. Usually 0 means success and non-zero means failure.

**Q5. What is the difference between for and while loops?**

A for loop iterates over a list or range, while a while loop runs as long as a condition remains true.
