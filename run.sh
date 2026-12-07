#!/bin/bash

# shellcheck disable=SC1091
source WEB01_bootstrap.sh
source SRV01_bootstrap.sh
source DB01_bootstrap.sh

VMIDS=(100 200 300)

SCRIPTS=(WEB01_bootstrap.sh SRV01_bootstrap.sh DB01_bootstrap.sh)
LOGFILE="/var/log/avtal_bootstrap/bootstrap_$(date +%F_%H%M%S).log"

mkdir -p /var/log/avtal_bootstrap/

# Make a failsafe to find if there is any VMs with certain VMIDs
check_vmids() {
    for id in "${VMIDS[@]}"; do
    if qm status "$id" &>/dev/null; then
    echo "$id already exists!" >&2
    exit 1 
    fi
done
}

# Make a function that runs the all the bootstrapped scripts
run_bootstraps(){
    for script in "${SCRIPTS[@]}"; do
    echo "=== Running script $script ($(date)) ==="
    bash "./$script"
    done
}

main(){
    check_vmids
    run_bootstraps
}
# Print the output and make a log file in /var/log/avtal_bootstrap/
main | tee -a "$LOGFILE"