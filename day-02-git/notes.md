# Day 2 - Initial Git & Github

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

## Troubleshooting Tasks

1. When committing, you encounter an error stating that the Git author identity has not been set.
Identify the problem.
```Bash
git config --list

git config --global user.name "author"
git config --global user.email "email@example.com"

git config --list
```
Note: Local configuration can override the global configuration.
Get the origin global configuration:
```Bash
git config --show-origin --get user.name
git config --show-origin --get user.email
```
2. A file has been added to the Staging Area by mistake, and you don't want it included in the commit.
Correct the situation without losing the changes made to the file.
```Bash
git restore --staged file_name
```
But `git restore file_name` converts working directory changes to the last commit and unstaged it.
3. A file with the extension .log is in .gitignore, but its changes are still visible in Git.
Find the cause and provide a solution.
`.gitignore` doesn't exit tracked files from git automatically.
```Bash
git rm -r --cached -- '*.log'
```
If .gitignore didn't commit:
```Bash
git add .gitignore
git status
git commit -m "Update gitignore and remove tracked log files"
```
4. You encounter a Remote Communication Error when Pushing. Simulate the scenario with a wrong URL or invalid Remote configuration and try to find the cause without guessing.
The problem maybe invalid URL, permission problems or authentication problems.
```Bash
git remote -v
git remote get-url origin
```
If the url is incorrect, so:
```Bash
git remote set-url origin correct_url
```
And if the remote doesn't exist:
```Bash
git remote add origin correct_url
```
Check connection and permission access of the repository:
```Bash
git ls-remote origin
```
And check the ssh connection:
```Bash
ssh -T git@gitlab.com
ssh -T git@github.com
```

## How to clone the project

1. Clone the project:
```Bash
git clone git@github.com:MoeinAfshari/devops-learning-lab.git
# or
git clone git@gitlab.com:MoeinAfshari/devops-learning-lab.git
```

## Other notes

1. We can have some remote and push and pull in them but one of them can be the main remote as origin.
2. Add a new remote (gitlab) after I created a blank project with a same name in the gitlab:
```Bash
git remote add gitlab git@gitlab.com:MoeinAfshari/devops-learning-lab.git
```
3. Connect my local computer to the Gitlab with ssh keys:
- Generate a ssh key in my local computer:
```Bash
ssh-keygen -t rsa -b 4096 -C "<comment>"
```
- Add the private ssh key to `ssh-agent`:
```Bash
ssh-add ~/.ssh/id_rsa
```
- Copy the public key and go to the gitlab account:
```
Edit profile->Access->SSH keys->Add new key->Add public key in the key box->Usage type: Authentication & Signing->Expiration date
```
- Verify the ssh connection:
```Bash
ssh -T git@gitlab.com
```
