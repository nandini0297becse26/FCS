#!/bin/bash
# =============================================================================
#  FoCS PRACTICAL - EXPERIMENT 13 : COMMAND FILE
#  System performance analysis - top, htop, vmstat, iostat, free
#  Nandini Aggarwal | Roll No: 2610990297 | Chitkara University
#  Run:  bash Experiment_13_Commands.sh
#  Lines starting with '# ' are optional/risky or need GUI/cloud - remove '# ' to run.
# =============================================================================
LAB="$HOME/focs_lab"
mkdir -p "$LAB"
section() { echo; echo "=================== $* ==================="; }

run() {
section "PROGRAM 13 : Performance monitoring (top, htop, vmstat, iostat, free)"
top -b -n 1 | head -n 15          # batch mode (lab used interactive 'top')
# htop                            # interactive; F10 or q to quit
vmstat 2 3
if command -v iostat >/dev/null; then iostat; else echo "iostat missing: sudo apt install sysstat"; fi
free -h
}

run
