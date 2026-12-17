## Troubleshooting Tasks

1. You have a local branch that doesn't exist on the remote. You need to publish it and set up the upstream for it.
Answer:
```Bash
git push -u origin branch_name
```
2. After push, run this command:
```Bash
git branch -vv
```
But you don't know what the information in front of each Branch means. Analyze the Tracking status.
Answer:
The out put is like:
```Plain text
* main        abc1234 [origin/main] Update README
  feature-x   def5678 [origin/feature-x: ahead 2] Add monitoring
```
| Section | Concept |
| :-----: | :-----: |
| `*` | The current branch |
| `main` | Name of branch |
| `abc1234` | Short hash of the last commit |
| `origin/main` | Upstream Branch |
| `ahead 2` | Two local commits ahead of the remote |
| `update README` | Last commit message |
3. After running `git fetch`, you notice that the remote branch has a new commit, but the local branch has not changed yet. Explain why and how you can compare the status of the two branches.
Answer:
```Bash
git fetch origin
git log --oneline local_branch..origin/main
```
This command shows the commits that they exist in the origin/main but they're not in the `local_branch`.
To see the differences between two branches:
```Bash
git log --left-right --oneline local_branch..origin/main
```
4. You encountered a Conflict during the Merge, but you want to cancel the Merge operation without completing it. How can you revert to the state before the Merge?
Answer:
```Bash
git merge --abort
```
To abort a running rebase:
```Bash
git rebase --abort
```
