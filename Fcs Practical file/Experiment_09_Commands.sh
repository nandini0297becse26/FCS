#!/bin/bash
# =============================================================================
#  FoCS PRACTICAL - EXPERIMENT 9 : COMMAND FILE
#  Creating and managing a GitHub repository; synchronizing local and remote repositories
#  Nandini Aggarwal | Roll No: 2610990297 | Chitkara University
#  Run:  bash Experiment_09_Commands.sh
#  Lines starting with '# ' are optional/risky or need GUI/cloud - remove '# ' to run.
# =============================================================================
LAB="$HOME/focs_lab"
mkdir -p "$LAB"
section() { echo; echo "=================== $* ==================="; }

run() {
section "PROGRAM 9 : GitHub - create, link, push, clone, pull"
echo "Needs a GitHub account and an empty repo 'github-sync-demo'."
echo "Replace nandini26cse with your GitHub username if different."
echo "Remove the '# ' on the lines below to run them."
# mkdir ~/github-sync-demo && cd ~/github-sync-demo
# git init
# echo "# GitHub Synchronization Lab" > README.md
# echo "console.log('Sync complete!');" > index.js
# git add . && git commit -m "feat: Initial project setup"
# git branch -M main
# git remote add origin https://github.com/nandini26cse/github-sync-demo.git
# git remote -v
# git push -u origin main
#
# # Clone into a second workspace and push a change
# cd ~
# git clone https://github.com/nandini26cse/github-sync-demo.git cloned_project
# cd ~/cloned_project
# echo "New line added from secondary environment." >> README.md
# git add README.md && git commit -m "docs: Update README from secondary workspace" && git push
#
# # Pull the update back into the first workspace
# cd ~/github-sync-demo
# git pull origin main
# cat README.md
}

run
