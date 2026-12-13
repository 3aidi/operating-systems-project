5.2 Git configuration and local repository

Configuration:
  git config --global user.name "Ahmed Hatem"
  git config --global user.email "<ahmedhatemelsandfawy36@gmail.com>"
  git config user.name / git config user.email   (to verify)

Initialize a repository:
  git init

The three areas of Git:
1. Working directory: the project folder where we create and edit files.
   Changes here are not yet tracked for saving.
2. Staging area (index): a holding area where we choose which changes
   will go into the next commit. Filled with "git add".
3. Commit history (repository): the permanent record of snapshots.
   Each commit has a hash, author, date and message. Created with
   "git commit" and viewed with "git log".

Flow: working directory --git add--> staging area --git commit--> history

Commands demonstrated:
  git status   shows modified, staged and untracked files
  git add      moves changes to the staging area
  git commit   saves the staged changes into the history
  git log      shows the commit history
