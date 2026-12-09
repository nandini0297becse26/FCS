#!/bin/bash
# =============================================================================
#  FoCS PRACTICAL - EXPERIMENT 10 : COMMAND FILE
#  Cloud computing concepts - service models (IaaS, PaaS, SaaS) and deployment models
#  Nandini Aggarwal | Roll No: 2610990297 | Chitkara University
#  Run:  bash Experiment_10_Commands.sh
#  Lines starting with '# ' are optional/risky or need GUI/cloud - remove '# ' to run.
# =============================================================================
LAB="$HOME/focs_lab"
mkdir -p "$LAB"
section() { echo; echo "=================== $* ==================="; }

run() {
section "PROGRAM 10 : Cloud computing - IaaS, PaaS, SaaS"
echo "Part A (IaaS): Compute Engine VM 'cloud-lab' (e2-small, Ubuntu 22.04, us-central1-a)"
echo "Part B (PaaS): App Engine service 'default' (python311)"
echo "Part C (SaaS): Google Docs - FoCS_Cloud_Lab_Notes"
# Equivalent gcloud commands (need the Google Cloud SDK and a project):
# gcloud compute instances create cloud-lab --zone=us-central1-a \
#     --machine-type=e2-small --image-family=ubuntu-2204-lts --image-project=ubuntu-os-cloud
# gcloud compute ssh cloud-lab --zone=us-central1-a
# gcloud app deploy
# Commands run inside the cloud VM:
#   pwd; mkdir cloudlab && cd cloudlab
#   echo "Hello Cloud" > test.txt && cat test.txt
#   uname -a
}

run
