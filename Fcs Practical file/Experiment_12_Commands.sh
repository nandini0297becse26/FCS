#!/bin/bash
# =============================================================================
#  FoCS PRACTICAL - EXPERIMENT 12 : COMMAND FILE
#  Virtualization - creating and using a virtual machine
#  Nandini Aggarwal | Roll No: 2610990297 | Chitkara University
#  Run:  bash Experiment_12_Commands.sh
#  Lines starting with '# ' are optional/risky or need GUI/cloud - remove '# ' to run.
# =============================================================================
LAB="$HOME/focs_lab"
mkdir -p "$LAB"
section() { echo; echo "=================== $* ==================="; }

run() {
section "PROGRAM 12 : Virtualization - VirtualBox VM"
# VM creation is done in the VirtualBox GUI:
#   Name Ubuntu-Lab | Ubuntu 64-bit | 2048 MB RAM | 20 GB VDI (dynamic)
# Equivalent VBoxManage commands on the host:
# VBoxManage createvm --name Ubuntu-Lab --ostype Ubuntu_64 --register
# VBoxManage modifyvm Ubuntu-Lab --memory 2048 --cpus 2
# VBoxManage createmedium disk --filename Ubuntu-Lab.vdi --size 20480
# VBoxManage startvm Ubuntu-Lab
# Commands run inside the guest:
lsb_release -a
nproc && free -h | head -n 2
mkdir -p "$LAB/p12/lab" && cd "$LAB/p12/lab" || return
echo "Virtualization Lab" > test.txt && cat test.txt
uname -a
}

run
