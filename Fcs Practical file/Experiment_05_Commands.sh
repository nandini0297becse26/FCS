#!/bin/bash
# =============================================================================
#  FoCS PRACTICAL - EXPERIMENT 5 : COMMAND FILE
#  Process creation and management using fork(), exec() and wait()
#  Nandini Aggarwal | Roll No: 2610990297 | Chitkara University
#  Run:  bash Experiment_05_Commands.sh
#  Lines starting with '# ' are optional/risky or need GUI/cloud - remove '# ' to run.
# =============================================================================
LAB="$HOME/focs_lab"
mkdir -p "$LAB"
section() { echo; echo "=================== $* ==================="; }

run() {
section "PROGRAM 5 : Processes - fork(), exec(), wait()"
mkdir -p "$LAB/p5" && cd "$LAB/p5" || return

cat > fork_demo.c <<'CEOF'
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
int main() {
    pid_t pid = fork();
    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD] PID: %d | Parent PID (PPID): %d\n", getpid(), getppid());
    } else {
        printf("[PARENT] PID: %d | Spawned Child PID: %d\n", getpid(), pid);
    }
    return 0;
}
CEOF

cat > exec_demo.c <<'CEOF'
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
int main() {
    pid_t pid = fork();
    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD] Replacing process image with 'ls -l'...\n");
        execlp("ls", "ls", "-l", NULL);
        perror("execlp failed");
        exit(EXIT_FAILURE);
    } else {
        printf("[PARENT] Child spawned. Parent continuing execution...\n");
    }
    return 0;
}
CEOF

cat > wait_demo.c <<'CEOF'
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>
int main() {
    int status;
    pid_t pid = fork();
    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD] Working... sleeping for 2 seconds.\n");
        sleep(2);
        printf("[CHILD] Exiting with status code 42.\n");
        exit(42);
    } else {
        printf("[PARENT] Waiting for child (PID: %d) to complete...\n", pid);
        pid_t terminated_child = wait(&status);
        if (WIFEXITED(status)) {
            printf("[PARENT] Child PID %d finished normally with exit code: %d\n",
                   terminated_child, WEXITSTATUS(status));
        }
    }
    return 0;
}
CEOF

gcc -Wall fork_demo.c -o fork_demo && ./fork_demo
gcc -Wall exec_demo.c -o exec_demo && ./exec_demo
sleep 1
gcc -Wall wait_demo.c -o wait_demo && ./wait_demo
ps -ef | head -n 7
}

run
