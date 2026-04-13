#!/bin/bash

# Function to check connectivity to a machine
check_connectivity() {
    machine=$1

    echo "Pinging $machine..."
    ping -c 3 "$machine" > /dev/null 2>&1

    # Check the exit status of ping command
    if [ $? -eq 0 ]; then
        echo "$machine is reachable."
    else
        echo "$machine is unreachable."
    fi

    echo "-----------------------------"
}

# Main script

echo "Please provide the input file containing the list of Linux machines:"
read servers

# Check if the input file exists
if [ ! -f "$servers" ]; then
    echo "Input file not found. Exiting."
    exit 1
fi

# Read IP addresses from input file and check connectivity
while IFS= read -r machine_ip
do
    check_connectivity "$machine_ip"
done < "$servers"

echo "Connectivity check completed."
