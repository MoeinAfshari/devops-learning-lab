# Day 3 - Advanced Git

## HEAD and Branch

- Each branch can contain zero, one, or many commits. 
- The `master` or `main` branch is typically considered the primary or initial branch.
- A repository (project) can have multiple branches.
- `HEAD` is a pointer.
- A branch is a movable pointer to a commit.
- `HEAD` normally points to the currently checked-out branch.
- When you create a new commit, the current branch pointer moves to the new commit.
- In detached HEAD state, `HEAD` points directly to a commit instead of a branch.

## Branching Workflow

A branching workflow in Git is a way of managing your code development by creating separate branches for different tasks, features, or bug fixes.

### Common types of Git branching workflows

1. Git feature branch workflow: This is one of the simplest and most commonly used workflows. Every new feature gets its own branch.
2. Git flow workflow: Git flow is more structured branching strategy. It generally uses five types of branches:
| Branch | Purpose |
| :----: | :-----: |
| main | Contains production-ready code |
| develop | Contains ongoing development |
| feature/* | Used for developing new features |
| release/* | Used for preparing a release |
| hotfix/* | Used for fixing urgent production bugs |
3. GitHub flow: GitHub flow is a simple workflow commonly used in modern development teams. Github flow is also usually simpler and is structured around main, feature branch, and pull request.

## Merge and the differences between its types

### 1. Fast Forward Merge

A fast-forward merge is possible when the target branch is an ancestor of the source branch; In this case, Git simply moves the target branch pointer to the latest commit in the source branch. This strategy keeps the commit history linear.

### 2. Three Way Merge

A three-way merge accurs when a fast-forward merge is impossible. Instead of just moving the branch pointer forward, Git creates a new snapshot that results from this three-way merge and automatically creates a new commit that points to it. The new commit is the merging result of the ancestor commit, the last commit of the target branch and the last commit of the main branch.

## What's a "merge conflict" and how can it be resolved?

Git merge combines changes from different branches into one for smooth integration. If Git can't merge changes automatically, a merge conflict accurs and must be resolved manually.

To solve this problem:
```Bash
# 1. Check conflicted files
git status

# 2. Edit the conflicted files manually
vim file_name.txt

# 3. Mark conflicts as resolved
git add file_name.txt

# 4. Complete the merge
git merge --continue
# or
git commit -m "add conflict resolved"
```
To abort merging completely:
```Bash
git merge --abort
```

## The difference between merge and rebase

| Feature | Merge | Rebase |
| :-----: | :---: | :----: |
| Commit History | Preserves branch history | Replays commits on a new base |
| History Structure | May be non-linear | Often produces linear history |
| Commit Hashes | Existing commits remain unchanged | Replayed commits get new hashes |
| Merge Commit | Created when needed or with `--no-ff` | Not created by the rebase operation |
| Shared Branches | Generally safer | Avoid rewriting shared history |
| Main benefit | Preserves integration history | Creates a cleaner linear history |

## Remote Branch

Creating a remote Git branch allows multiple developers to work on different features or fixes simultaneously. It ensures a clean and organized workflow, enabling collaboration without affecting the main codebase.

Useful commands:
```Bash
# Show local branches
git branch

# Show remote-tracking branches
git branch -r

# Show all branches
git branch -a

# Fetch remote updates
git fetch origin

# Push a new branch and set upstream
git push -u origin feature/origin

# Track an existing remote branch
git switch --track origin/feature/login
```

**Note:** `origin/main` is a local remote-tracking refrence, it's not the local `main` branch and it's not a remote repository.

## Pull Request & Merge Request

Pull Requests (GitHub) and Merge Requests (GitLab) are collaboration features that allow developers to propose changes from a source branch into a target branch. They provide a place for code review, discussion, automated checks, and approval before changes are merged.

## Today's practical commands

1. Get the history of all branches:
```Bash
git log --oneline --graph --decorate --all
```
2. Create a branch and switch to that:
```Bash
git branch branch_name
git switch branch_name
# or 
git checkout -b branch_name
# or
git switch -c branch_name
```
3. Remove a branch:
```Bash
git branch -d branch_name
```
4. Merge a branch:
```Bash
git merge branch_name
```
5. Rebase a branch on the main branch:
```Bash
git rebase main
```
6. Push a branch in the origin remote:
```Bash
git push -u origin branch_name
```
7. Pull from a remote on the main branch:
```Bash
git pull origin main
```

## Troubleshooting

[Troubleshooting](troubleshooting.md) section includes 4 parts.
Each part is a troubleshooting example about Git commands.

## Aditional notes

1. Some concepts:
- `fetch`: Get new information from remote, without merging in the current branch.
- `diff`: Compare content of two versions.
- `log`: Check the difference in commit history.
- `merge`: Merge histories.
2. Check commits in the remote after fetching:
```Bash
git log --oneline origin/main
```
3. Check what commits are in the remote but they're not in the local:
```Bash
git log --oneline main..origin/main
```
