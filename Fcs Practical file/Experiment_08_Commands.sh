#!/bin/bash
# =============================================================================
#  FoCS PRACTICAL - EXPERIMENT 8 : COMMAND FILE
#  Linux command-line operations - file management, navigation, viewing, and help
#  Nandini Aggarwal | Roll No: 2610990297 | Chitkara University
#  Run:  bash Experiment_08_Commands.sh
#  Lines starting with '# ' are optional/risky or need GUI/cloud - remove '# ' to run.
# =============================================================================
LAB="$HOME/focs_lab"
mkdir -p "$LAB"
section() { echo; echo "=================== $* ==================="; }

run() {
section "PROGRAM 8 : Linux CLI - files, directories, viewing, help"
pwd
rm -rf "$LAB/cli_lab"; mkdir -p "$LAB/cli_lab/notes" "$LAB/cli_lab/data" && cd "$LAB/cli_lab" || return
touch notes/day1.txt notes/day2.txt data/dataset1.csv
echo "Linux CLI Fundamentals - Day 1 Notes" > notes/day1.txt
echo "Linux CLI Fundamentals - Day 2 Notes" > notes/day2.txt
cp notes/day1.txt notes/day1_backup.txt && mv notes/day1_backup.txt data/
mv notes/day2.txt notes/day2_archived.txt
ls -l notes data
head -n 2 notes/day1.txt
tail -n 2 /etc/passwd
# less -N /etc/passwd
whatis ls
ls --help | head -n 5
man -k copy | head -n 3
cd .. && rm -f cli_lab/data/day1_backup.txt cli_lab/data/dataset1.csv   # (lab used rm -i)
rmdir cli_lab/data
}

run
