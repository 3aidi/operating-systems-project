5.3 Track and review changes

Step 1: Modify a tracked file
  Added a header comment to python/main.py.

Step 2: Inspect the change
  git status   shows "modified: .../python/main.py" (not staged yet)
  git diff     shows the exact change: the new line is marked with "+"
               (+# Student average calculator (Python version))

Step 3: Stage and commit with a meaningful message
  git add Subproject-2-Programming/ahmed-programs/python/main.py
  git commit -m "Add header comment to Python program"

Step 4: Review the history
  git log --oneline -3
  The history shows each commit in order (5.1, 5.2, then this change),
  which records how the project developed step by step.
