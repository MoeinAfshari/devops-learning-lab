## Troubleshooting Tasks - Debugging python scripts

### Scenario 1 - Missing Dictionary Key

Consider the following code:
```Python
server = {
    "name": "web-01",
    "ip": "192.168.1.10"
}

print(server["status"])
```
- What error is happening? 
- How can you prevent the program from stopping unexpectedly? 
- What is the difference between accessing `server["status"]` and `server.get("status")`?

#### Answer

- `KeyError` occurred.
- With define try and except:
```Python
server = {
    "name": "web-01",
    "ip": "192.168.1.10"
}

try:
    print(server["status"])
except KeyError:
    print("Error: This key doesn't exist.")
```
- `server["status"]` msut return the value and if the key doesn't exist, it returns an error while `server.get("status")` returns the value of key and if it doesn't exist, it returns `None` and you can pass a default value as parameter two in that like:
```Python
server.get("status", "unknown")
```
| Expression | Key missing | Key exists with `None` |
| :--------: | :---------: | :--------------------: |
| `server["status"]` | KeyError | None |
| `server.get("status")` | None | None |
| `server.get("status", "unknown")` | unknown | None |

### Scenario 2 - File Not Found

```Python
with open("servers.json", "r") as file:
    data = json.load(file)
```
Suppose the file does not exist. 
- What exception occurs? 
- How should it be handled? 
- Is it better to handle all exceptions with one except Exception?

#### Answer

- `FileNotFoundError` exception occurred.
- It should be handled with try exception:
```Python
try:
    with open("servers.json", "r") as file:
        data = json.load(file)

except FileNotFoundError:
    print("Error: The file was not found!")
```
- If we just want to say an error occured, that's better to use from one Exception. but if we want to help to user to find the error with specific messages, we use an except for each error.
- `Exception` catches a broad range of ordinary exceptions.
- `FileNotFoundError` identifies a missing file.
- `PermissionError` identifies an access problem.
- `json.JSONDecodeError` identifies invalid JSON.

### Scenario 3 - Invalid JSON

Suppose the JSON file is saved incompletely:
```Python
{
  "server": "web-01",
  "status": "active",
```
- What error is occurring? 
- How can you tell it from FileNotFoundError? 
- How should the program behave in this situation?

#### Answer

- The `JSONDecodeError` occurred.
- With using try and exceptions. For example:
```Python
import json

try:
    with open("servers.json", "r") as file:
        data = json.load(file)

except FileNotFoundError:
    print("File not found!")

except json.JSONDecodeError:
    print("Invalid JSON format!")
```
**Note:** An empty JSON file also produces JSONDecodeError, because it doesn't contain valid JSON data.
- If it doesn't have try and exceptions, it crashes and returns errors.

### Scenario 4 - Subprocess Problems

Check these three situations:
1. Execution of a non-existent command:
```Python
subprocess.run(
    ["fake_command"],
    capture_output=True,
    text=True,
    check=True
)
```
2. Failed command execution with check=True, for example running ls with an invalid Option.
3. Run the command without text=True and check the output type stdout.

For each case, specify: 
- What is happening? 
- What Exception or data type are you getting? 
- How should you handle it?

#### Answer

1. I got `FileNotFoundError` because python cannot find the executable, so the process can't be started. I should have a `FileNotFoundError` exception to handle this problem.
2. I got `CalledProcessError` because the executable exists and starts successfully, but it exits with a non-zero status. I should have an exception like:
```Python
except subprocess.CalledProcessError as e:
    print(e.returncode)
    print(e.stdout)
    print(e.stderr)
```
3. Without `text=True`, subprocess output is returned as bytes rather than strings. So I got `<class 'bytes'>`. I can handle it with:
```Python
hostname = result.stdout.decode("utf-8")
```
