#!/bin/bash
# =============================================================================
#  FoCS PRACTICAL - EXPERIMENT 2 : COMMAND FILE
#  Basic Commands of Linux OS - ls, cd, cp, mv, rm, cat, less, whereis, whatis and their options
#  Nandini Aggarwal | Roll No: 2610990297 | Chitkara University
#  Run:  bash Experiment_02_Commands.sh
#  Lines starting with '# ' are optional/risky or need GUI/cloud - remove '# ' to run.
# =============================================================================
LAB="$HOME/focs_lab"
mkdir -p "$LAB"
section() { echo; echo "=================== $* ==================="; }

run() {
section "PROGRAM 2 : Basic Linux commands (ls, cd, cp, mv, rm, cat, less, whereis, whatis)"
pwd
mkdir -p ~/linux_lab/docs && cd ~/linux_lab || return
echo "Line 1: Linux system administration" > sample.txt
echo "Line 2: Command line interface basics" >> sample.txt
ls -l; ls -a; ls -lh; ls -R; ls -lt
cp -v sample.txt docs/sample_backup.txt
cp -i sample.txt docs/sample_copy.txt < /dev/null
cp -r docs docs_copy
mv -v sample.txt primary.txt
cat -n primary.txt
cat -b primary.txt
cat -E primary.txt
cat -s primary.txt
# less -N primary.txt      # interactive: /pattern search, G end, g start, q quit
ls -la
whereis ls
whereis -b ls
whereis -m ls
whatis cat less
whatis -w 'ls*'
cd - >/dev/null; cd ~ || return
rm -r ~/linux_lab          # (lab used: rm -ri ~/linux_lab, answering y to each prompt)
}

run
