#!/bin/bash
# Author: SAHIL KUMAR
# Description: Prints a formatted system information report

NAME="SAHIL KUMAR"
ROLL="2601420009"

echo "=============================================="
echo "System Report | Name: $NAME | Roll No: $ROLL | Date: $(date)"
echo "=============================================="

echo ""
echo "--- CPU ---"
lscpu | awk -F: '/^Model name/ {gsub(/^[ \t]+/, "", $2); print "Model: " $2}'
lscpu | awk -F: '/^Core\(s\) per socket/ {c=$2} /^Socket\(s\)/ {s=$2} END {print "Cores: " c*s}'

echo ""
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2; print "Used:  " $3}'

echo ""
echo "--- Top 3 Processes by CPU ---"
printf "%-12s %-8s %-6s %s\n" "USER" "PID" "%CPU" "COMMAND"
ps -eo user,pid,ppid,%cpu,comm --no-headers | awk -v me=$$ '$2 != me && $3 != me' | sort -nrk 4 | head -3 | awk '{printf "%-12s %-8s %-6s %s\n", $1, $2, $4, $5}'

echo ""
echo "Report generated successfully."
