## Troubleshooting Tasks

### Bug Investigation

1. Scenario 1: Problem with files with spaces.
We have a script that scans files in a directory, but it doesn't work properly on some file names.
```Bash
#!/bin/bash

for file in $@
do
    echo "$file"
done
```
Why might files with spaces in their names not be processed correctly?
Answer:
When `$@` is used without quoting, word splitting and then pathname expansion occurs.
Modified code:
```Bash
#!/bin/bash

for file in "$@"
do
  printf '%s\n' "$file"
done
```
2. Scenario 2: Argument Problem.
```Bash
#!/bin/bash

if [ $1 = "start" ]; then
    echo "Starting service"
else
    echo "Unknown command"
fi
```
What might happen if a script is run without arguments or with arguments containing spaces?
Answer:
```Bash
#!/bin/bash

arg="${1:-}"

if [ -z "$arg" ]; then
  echo "Please enter an argument!" >&2
  exit 1
fi

if [ "$arg" = "start" ]; then
  echo "Starting service"
else
  echo "Unknown command"
fi
```
3. Scenario 3: Exit Code Problem.
```Bash
#!/bin/bash

mkdir /tmp/devops-test
echo "Directory creation finished"

if [ $? -eq 0 ]; then
    echo "Success"
else
    echo "Failed"
fi
```
Does the condition in this script actually check the success of the mkdir command? Why?
Answer:
The `$?` variable holds the status of the last command executed. So here the status of echo was checked, not `mkdir`.
```Bash
if mkdir -p /tmp/devops-test; then
  echo "Directory is ready"
else
  echo "Failed to create directory" >&2
  exit 1
fi
```
4. Scenario 4: Pipeline Problem.
Run the following command:
```Bash
false | true

echo $?
```
Now run this:
```Bash
set -o pipefail
false | true

echo $?
```
Analyze the differential results. 
Also explain why in some DevOps scripts, ignoring an error in one of the pipeline steps can be problematic.
Answer:
pipefail does not display the status of each command individually; rather, if at least one command in the Pipeline fails, the status of the entire Pipeline becomes non-zero. Its value is equal to the Exit Status of the last failed command in the Pipeline.
