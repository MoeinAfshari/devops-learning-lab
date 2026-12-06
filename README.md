# DevOps Learning Lab

This is a learning repository. I'm following a 30-day DevOps learning plan.

## The goal of creating repository

This is a collection of my DevOps projects. I know that I have a long way to becoming a professional DevOps engineer but I also know that I'm excited about it.

## Structure of files

Each day has a separate directory.

The current structure of files:
```Bash
.
├── day-02-git
│   ├── notes.md
│   └── sample.conf
├── .env.example
├── .gitignore
├── README.md
```

## .gitignore

`.gitignore` file ignores some files and directories that they don't need to show in git for security concepts. Some of them don't exist right now in my repository but they will add in the future and this almost is a global structure of `.gitignore` that I'm used.
```Bash
.env
*.log
*.bak
tmp/
.venv/
__pycache__/
```

## Important Git commands

1. Convert a directory to a git repo:
```Bash
git init
```
2. Add a file on the stage:
```Bash
git add file
```
3. Commit a file in the git:
```Bash
git commit -m "comment of commit"
```
4. Upload local commits to a remote repository:
```Bash
git push -u origin main
```
5. This command actually is a combination of Fetch and merging the received changes with the current branch:
```Bash
git pull origin main
```
6. Fetch gets the remote changes but doesn't merge them to the working directory.

## Explanation of the change cycle up to commit and push

1. After the changes, can add them one by one to the git or some of them or all of them. After add files, they put on the staging area.
```Bash
git add file
git add file1 file2 file3
git add -A
```
2. This command automatically stages and commits modified and deleted files that have already been tracked by Git. But it doesn't include new files and untracked files.
```Bash
git commit -a -m "comment of commit"
```
3. After staging is the turn of commit. commit command commit files from staging area to the git directory.

## How to clone the project

1. Clone the project:
```Bash
git clone git@github.com:MoeinAfshari/devops-learning-lab.git
# or
git clone git@gitlab.com:MoeinAfshari/devops-learning-lab.git
```
