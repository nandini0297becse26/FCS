#!/bin/bash
# =============================================================================
#  FoCS PRACTICAL - EXPERIMENT 6 : COMMAND FILE
#  Linux memory management - free, vmstat, malloc, sbrk
#  Nandini Aggarwal | Roll No: 2610990297 | Chitkara University
#  Run:  bash Experiment_06_Commands.sh
#  Lines starting with '# ' are optional/risky or need GUI/cloud - remove '# ' to run.
# =============================================================================
LAB="$HOME/focs_lab"
mkdir -p "$LAB"
section() { echo; echo "=================== $* ==================="; }

run() {
section "PROGRAM 6 : Memory management (free, vmstat, sbrk, malloc)"
mkdir -p "$LAB/p6" && cd "$LAB/p6" || return

cat > sbrk_demo.c <<'CEOF'
// sbrk_demo.c - Tracing Heap Expansion with sbrk()
#define _DEFAULT_SOURCE
#include <stdio.h>
#include <unistd.h>
#include <stdint.h>
int main() {
    void *current_brk = sbrk(0);
    printf("[START] Current Program Break: %p\n", current_brk);
    intptr_t increment = 131072; // 128 KB
    void *previous_brk = sbrk(increment);
    void *new_brk = sbrk(0);
    printf("[AFTER sbrk(+128KB)]\n Previous Break: %p\n New Break   : %p\n Address Offset: %ld bytes\n",
           previous_brk, new_brk, (long)((char *)new_brk - (char *)previous_brk));
    sbrk(-increment);
    printf("[RESTORED] Program Break: %p\n", sbrk(0));
    return 0;
}
CEOF

cat > malloc_threshold.c <<'CEOF'
// malloc_threshold.c - Observing Heap (<128KB) vs mmap (>=128KB)
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <malloc.h>
int main() {
    mallopt(M_MMAP_THRESHOLD, 128 * 1024);
    printf("PID: %d\n", getpid());
    void *small_ptr = malloc(10 * 1024);
    printf("1. Small Allocation (10240 bytes): %p (Heap/brk)\n", small_ptr);
    void *large_ptr = malloc(500 * 1024);
    printf("2. Large Allocation (512000 bytes): %p (mmap)\n", large_ptr);
    free(small_ptr);
    free(large_ptr);
    return 0;
}
CEOF

# demand_paging.c - allocates 100 MB, touches it page by page and pauses so
# that /proc/<pid>/maps and 'free'/'vmstat' can be inspected.
cat > demand_paging.c <<'CEOF'
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
int main() {
    size_t size = 100UL * 1024 * 1024;           // 100 MB
    char *buf = malloc(size);                    // mmap'd, not yet in RAM
    if (!buf) { perror("malloc"); return 1; }
    printf("PID: %d | allocated 100 MB at %p\n", getpid(), (void *)buf);
    printf("Pages are not resident yet (demand paging). Touching them now...\n");
    for (size_t i = 0; i < size; i += 4096) buf[i] = 1;   // page faults
    printf("All pages touched. Sleeping 5 s - inspect /proc/%d/maps\n", getpid());
    sleep(5);
    free(buf);
    return 0;
}
CEOF

free -h
vmstat 1 3
gcc -Wall sbrk_demo.c -o sbrk_demo && ./sbrk_demo
gcc -Wall malloc_threshold.c -o malloc_threshold && ./malloc_threshold
gcc -Wall demand_paging.c -o demand_paging
./demand_paging &
sleep 1
head -n 5 /proc/$!/maps
free -h
wait
}

run
