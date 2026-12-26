## Notes

### 1. Python variables & Data types

Data types in Python define the type of value stored in a variable and determine the operations that can be performed on that data.
Python Data Types: Set, Bolean, Dictionary, Sequence Type -> (String, List, Tuple), Numeric -> (Integer, Float, Complex Number).

Variables are used to store data that can be referenced and manipulated during program execution. A variable is essentially a name that is assigned to a value. For example:
```Python
age = 21
_color = "Black"
bool1 = True
```

### 2. The difference between list & dictionary

| Feature | List | Dictionary |
| :-----: | :--: | :--------: |
| Structure | Stores elements in a sequence | Stores data as key-value pairs |
| Syntax | Uses [ ] | Uses { } |
| Access | Elements are accessed using indexes | Values are accessed using keys |
| Indexing | Uses integer indexes starting from 0 | Does not use indexes |
| Keys | Does not have keys | Keys must be unique and hashable |
| Duplicates | Allows duplicate elements | Does not allow duplicate keys, but values can be duplicated |

### 3. Loops & Conditions

Conditions usually check one or some conditions and have some statements for every situation. Loops are used to execute a block of code repeatedly until a condition is met or all items in a sequence are processed. The main types are For loops (iterating over sequences) and While loops (executing code based on a condition).

### 4. How to define a function

A function in python:
```Python
def function_name(input = defult_value_of_input):
    statements
    return output

# call the function
function_name(my_input)
```

### 5. Read & write in files

Read from a file:
```Python
file = open("file_path", encoding="utf-8")
content = file.read()
print(content)
file.close()
```

Write to a file:
```Python
with open("file_path", 'w', encoding="utf-8") as f:
    f.write("Created using write mode.\n")
    f.read("Second line.\n")

with open("file_path", 'a', encoding="utf-8") as f:
    f.write("Third line.\n")
```

### 6. JSON Serialization and Deserialization

```Python
import json

data = {"name": "Moein", "age": 26, "family": "Afshari"}

# Serialize -> JSON String
json_data = json.dumps(data)
print(json_data)

# Deserialize -> Python object
data = json.loads(json_data)
print(data)
```

### 7. Exception Handling

Exception Handling allows a program to handle unexpected errors during execution in a controlled way, instead of crashing abruptly. It enables programs to detect errors, manage them properly and continue execution wherever possible.

For example:
```Python
def set(age):
    if age < 0:
        raise ValueError("Age cannot be negative.")
    print(f"Age set to {age}")

# Exception handling
try:
    set(-4)
except ValueError as e:
    print(e)
except Exception as e:
    print("An unexpected error occurred. please try again!")
```

### 8. The difference between `try`, `except` and `finally`

- `try` tries to run the codes without any error but if an error occurred, the error pass to the except.
- `except` runs with an exception name and every `except` can handle one or more exception errors.
- `finally` runs in any case, doesn't matter an exception occurred or not.

### 9. `subprocess.run()` Usage

The subprocess module is used to run external programs or system commands from Python. It allows to execute commands, capture their output and interact with other processes.
```Python
import subprocess
res = subprocess.run(["python", "--version"], capture_output=True, text=True)
print(res.stdout)
```

### 10. The difference `stdout` and `stderr` in subprocess

`stdout` returns the normal output value from subporcess while `stderr` returns error values.

### 11. `returncode` concept

Every running command returns an exit status code in the linux. `returncode` is a return value from `subporcess.run()` that is the exit status code.

### 12. The difference between `check=True` and `check=False`

If check is true, and the process exits with a non-zero exit code, a `CalledProcessError` exception will be raised. Attributes of that exception hold the arguments, the exit code, and stdout and stderr if they were captured. but `check=False` doesn't pay attention to these problems.

### 13. The difference between Python and Bash

| NO. | PYTHON | BASH |
| :-: | :----: | :--: |
| 1 | Python is highly efficient programming language used for general-purpose programming. | Bash is not a programming language, it is a command-line interpreter. |
| 2 | Python is based on object-oriented programming | Bash is a software replacement for the original Bourne shell. |
| 3 | Python is easy, simple and powerful language. | Bash is tough to write and not powerful as python. |
| 4 | It is specially designed for web and app development. | It is found on Linux distributions and macOS. |
| 5 | Python is more efficient and is known for its consistency and readability. | It does not deal with frameworks. |
| 6 | It supports OOP and allow users to easily and neatly break problems. | Bash does not support OOP and it only understands text.L |
| 7 | It is easier to maintain than bash | It is harder to maintain as compared to python |
| 8 | It require third party programs to be installed | It does not require any third party apps/programs to be installed |
| 9 | It is better to use python when script is larger than 100 lOC. | For smaller script Bash is good. |
