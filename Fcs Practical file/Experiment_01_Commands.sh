#!/bin/bash
# =============================================================================
#  FoCS PRACTICAL - EXPERIMENT 1 : COMMAND FILE
#  Installation, Configuration and Customization of Linux; Introduction to GCC; Compilation and Execution; Time Stamping; Automating with Makefile
#  Nandini Aggarwal | Roll No: 2610990297 | Chitkara University
#  Run:  bash Experiment_01_Commands.sh
#  Lines starting with '# ' are optional/risky or need GUI/cloud - remove '# ' to run.
# =============================================================================
LAB="$HOME/focs_lab"
mkdir -p "$LAB"
section() { echo; echo "=================== $* ==================="; }

run() {
section "PROGRAM 1 : Linux install, GCC, time stamping, Makefile"
mkdir -p "$LAB/p1" && cd "$LAB/p1" || return

# ---- (a) VirtualBox installation: done in the GUI (settings used) ----
#   VM Name : Nandini-Ubuntu      ISO : ubuntu-25.04-desktop-amd64.iso
#   RAM 4096 MB | 2 CPUs | EFI enabled | VDI disk 25 GB (dynamically allocated)
# Verify inside the guest:
lsb_release -ds
uname -rm

# ---- (b) GCC ----
# sudo apt update
# sudo apt install build-essential
gcc --version
make --version | head -n 1

cat > hello.c <<'CEOF'
#include <stdio.h>
int main() {
    printf("Hello World!\n");
    return 0;
}
CEOF

gcc -E hello.c -o hello.i      # 1. Preprocessing
gcc -S hello.i -o hello.s      # 2. Compilation to assembly
gcc -c hello.s -o hello.o      # 3. Assembly to object file
gcc hello.o -o hello           # 4. Linking
file hello.o hello
ls -l hello*
./hello
echo "Exit code: $?"
gcc -Wall hello.c && ./a.out   # one-step build and run

# ---- (c) Time stamping ----
mkdir -p ~/ts_lab && cd ~/ts_lab || return
echo "hello nandini" > notes.txt
ls -lu notes.txt                         # access time
ls -lc notes.txt                         # status change time
touch -a -t 202601151030.00 notes.txt    # set atime
touch -m -t 202602201445.00 notes.txt    # set mtime
stat notes.txt

# ---- (d) Makefile ----
mkdir -p "$LAB/p1/make_demo" && cd "$LAB/p1/make_demo" || return
cat > calc.h <<'CEOF'
int add(int, int);
int sub(int, int);
int mul(int, int);
CEOF
cat > main.c <<'CEOF'
#include <stdio.h>
#include "calc.h"
int main() {
    int a, b, c;
    printf("Welcome to main\n");
    a = add(3, 4); printf("sum is %d\n", a);
    b = sub(3, 2); printf("sub is %d\n", b);
    c = mul(3, 2); printf("mul is %d\n", c);
    return 0;
}
CEOF
echo 'int add(int a, int b) { return a + b; }' > add.c
echo 'int sub(int a, int b) { return a - b; }' > sub.c
echo 'int mul(int a, int b) { return a * b; }' > mul.c
# NOTE: Makefile recipe lines must start with a TAB character
printf 'test.exe: main.o add.o sub.o mul.o\n\tgcc -o test.exe main.o add.o sub.o mul.o\nmain.o: main.c calc.h\n\tgcc -c main.c\nadd.o: add.c calc.h\n\tgcc -c add.c\nsub.o: sub.c calc.h\n\tgcc -c sub.c\nmul.o: mul.c calc.h\n\tgcc -c mul.c\nclean:\n\trm -f *.o *.exe\n' > Makefile
make
./test.exe
make clean
}

run
