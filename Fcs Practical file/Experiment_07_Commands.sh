#!/bin/bash
# =============================================================================
#  FoCS PRACTICAL - EXPERIMENT 7 : COMMAND FILE
#  Version control and basic Git operations
#  Nandini Aggarwal | Roll No: 2610990297 | Chitkara University
#  Run:  bash Experiment_07_Commands.sh
#  Lines starting with '# ' are optional/risky or need GUI/cloud - remove '# ' to run.
# =============================================================================
LAB="$HOME/focs_lab"
mkdir -p "$LAB"
section() { echo; echo "=================== $* ==================="; }

run() {
section "PROGRAM 7 : Git basics"
git config --global user.name "Nandini"
git config --global user.email "nandini26cse@gmail.com"
git config --global init.defaultBranch main
git config --list | head -n 8

rm -rf "$LAB/git_demo"; mkdir -p "$LAB/git_demo" && cd "$LAB/git_demo" || return
git init
echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status
git add . && git commit -m "Initial commit: Add README.md and app.js"
echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md && git commit -m "docs: Update README with lab summary"
git log --oneline
}

run
