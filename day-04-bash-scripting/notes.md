# Day 4 - Bash Scripting

## Bash script examples

I have some Bash script examples and a main example that it's a log summary.
- [Log summary](./main_script/log_summary.sh)
- [Array](./examples/1.arrays.sh)
- [Return values](./examples/2.return_values.sh)
- [File inspector](./examples/3.file_inspector.sh)
- [System tool](./examples/4.system_tool.sh)
- [Error handling](./examples/5.error_handling.sh)

## Troubleshooting

[Troubleshooting](troubleshooting.md) is a section that includes 4 scenarios.

## Standard Bash script structure

A sntanrd bash script file has `.sh` extention.
A standard bash script is functional and it has error handling.
A base template of a bash script is like:
```Bash
#!/usr/bin/env bash
#
# A description about bash script file

do_something

main() {
  do_something
}

main "$@"
```

## The difference between some internal variables (present variables)

| Internal variable | Usage |
| :---------------: | :---: |
| `$1` | Returns the first argument |
| `$@` | Returns a list of all arguments |
| `$#` | Returns the count of arguments |
| `$?` | Returns the last status code |

## The difference between `'` & `"`

Single quotes won't interpolate anything, but double quotes will. For example: variables, backticks, certain `\` escapes, etc.
For example:
```Bash
echo "$(echo "Moein")"
# output
Moein
```
But:
```Bash
echo '$(echo "Moein")'
# output
$(echo "Moein")
```

## Usage of `case`, `if` and loops

`case` is used when we have some specific options.
`if` is used when we wanna check a condition has happened or not.
Loops are used to repeat somethings.

## How to define a Function and use local

A function defines like:
```Bash
func() {
}
```
We can define some script (commands) in that and run it:
```Bash
func
```
Local variables just defined in a function and that function knows them. for example:
```Bash
func() {
  local prompt
  prompt="Welcome Here!"
  echo $prompt
}
```

## The difference between `exit` and `return`

`exit` can get an exit code; Its default exit code is 0. It exits from the bash script code (file). 
`return` can get an exit code; It just exits from the current function. its defaut number is zero and sets as exit code of the function.

## The concept of Exit Code

Exit code shows the status the executed command. Zero is successful status and all other non-zero exit codes are unsuccessful. non-zero exit codes are from 1 to 255.

## The difference between STDOUT and STDERR

STDOUT number is 1 and it means the normal output of anything in bash commands or bash scripting.
STDERR number is 2 and it means the error output of anything in bash commands or bash scripting.

## Redirection and Pipe

Redirection sends the output of a command to a file, reads input from a file and lets you separate normal output from error messages.
For example:
```Bash
# Override a file with Hello world
echo "Hello world" > greeting.txt
# Append in the end of file
echo "Hello world" >> greeting.txt
# Get number of file lines
wc -l < names.txt
# Hide errors
ls names.txt missing.txt 2>/dev/null
```
A pipe (|) connects the standard output (stdout) of one command directly into the standard input (stdin) of the next command.
For example for get count of the non-hidden files & directories in the current directory:
```Bash
ls -1 | wc -l
```

## Usage of Shellcheck and Bash Syntax Check

Shellcheck: Shellcheck is an open source static analysis tool that automatically finds bugs in your shell script.
```Bash
shellcheck scriptname
```
Bash syntax check:
```Bash
bash -n scriptname
```
This validates syntax but won't check if your bash script tries to execute a command that isn't in your path, like `ech hello` instead of `echo hello`.
