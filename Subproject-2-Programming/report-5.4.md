5.4 Connect the repository to GitHub

Remote:
  git remote -v
  origin points to the GitHub repository (via SSH).

Authentication:
  SSH key. Test: ssh -T git@github.com
  No passwords or tokens are stored in project files.

push: upload local commits to GitHub
  git push

pull: download new changes from GitHub and merge them into the
  current branch
  git pull
  Result: "Already up to date." for branch ahmed.

clone: (to be added)

Local vs remote repository:
  Local repository: the copy on my computer. Works offline and holds
  my commits.
  Remote repository: the shared copy on GitHub. Used to back up work
  and collaborate with the team.
