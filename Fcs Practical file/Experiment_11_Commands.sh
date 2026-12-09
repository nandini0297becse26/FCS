#!/bin/bash
# =============================================================================
#  FoCS PRACTICAL - EXPERIMENT 11 : COMMAND FILE
#  Creating and configuring a cloud virtual machine; basic Linux operations on it
#  Nandini Aggarwal | Roll No: 2610990297 | Chitkara University
#  Run:  bash Experiment_11_Commands.sh
#  Lines starting with '# ' are optional/risky or need GUI/cloud - remove '# ' to run.
# =============================================================================
LAB="$HOME/focs_lab"
mkdir -p "$LAB"
section() { echo; echo "=================== $* ==================="; }

run() {
section "PROGRAM 11 : Cloud VM - basic Linux operations"
# Create the VM in the Google Cloud console (Compute Engine > Create instance)
# Then connect with 'SSH' from the browser and run the commands below.
# These run fine on any Linux machine too:
mkdir -p "$LAB/p11" && cd "$LAB/p11" || return
pwd
ls
mkdir -p cloudlab && cd cloudlab || return
echo "Cloud Computing Lab" > test.txt && cat test.txt
whoami
free -h
df -h
uname -a
}

run
