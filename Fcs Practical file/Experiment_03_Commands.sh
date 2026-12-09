#!/bin/bash
# =============================================================================
#  FoCS PRACTICAL - EXPERIMENT 3 : COMMAND FILE
#  Directory-oriented commands - cd, pwd, mkdir, rmdir and their options
#  Nandini Aggarwal | Roll No: 2610990297 | Chitkara University
#  Run:  bash Experiment_03_Commands.sh
#  Lines starting with '# ' are optional/risky or need GUI/cloud - remove '# ' to run.
# =============================================================================
LAB="$HOME/focs_lab"
mkdir -p "$LAB"
section() { echo; echo "=================== $* ==================="; }

run() {
section "PROGRAM 3 : Directory commands (cd, pwd, mkdir, rmdir)"
mkdir -p "$LAB/p3" && cd "$LAB/p3" || return
pwd
mkdir -pm 755 app/build/logs/2026
ls -ld app app/build/logs/2026
ln -sfn /usr/share link_dir          # (lab used /var/www/html)
cd link_dir || return
pwd -L
pwd -P
cd -
mkdir -pv grandparent/parent/nested
rmdir -pv grandparent/parent/nested
cd ~ || return
}

run
