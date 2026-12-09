#!/bin/bash
# =============================================================================
#  FoCS PRACTICAL - EXPERIMENT 4 : COMMAND FILE
#  Basic and user status commands - su, sudo, man, help, history, who, whoami, id, uname, uptime, free, tty, cal, date, hostname, reboot, clear
#  Nandini Aggarwal | Roll No: 2610990297 | Chitkara University
#  Run:  bash Experiment_04_Commands.sh
#  Lines starting with '# ' are optional/risky or need GUI/cloud - remove '# ' to run.
# =============================================================================
LAB="$HOME/focs_lab"
mkdir -p "$LAB"
section() { echo; echo "=================== $* ==================="; }

run() {
section "PROGRAM 4 : Basic and user status commands"
whoami
id
id -u; id -g; id -G; id -un
who -H
who -b
tty
hostname
hostname -i
sudo -l 2>/dev/null || echo "(sudo -l needs a sudo-enabled user)"
uname -a
uname -s; uname -r; uname -m
uptime
uptime -p
uptime -s
free -h
free -m
date
date +"%Y-%m-%d %H:%M:%S"
date -u
cal
cal 11 2026
cal -3
cal -y
help -d cd
man -f ls
man -k "list directory" | head -n 3
history 4
# su - nandini         # switch user (asks for password)
# su -c 'whoami' root
# sudo -i              # root shell
# sudo -u nandini whoami
# sudo -v              # refresh sudo timestamp
# sudo -k              # forget sudo credentials
# clear                # clear the terminal
# history -c           # clear history
# sudo reboot          # restarts the machine
}

run
