#!/bin/bash
# sysinfo.sh — System Information Report
# Author: Vedant Bhardwaj (B.Tech CSE (AI & ML), Section E, Batch 2026-30)
# CSE103 Capstone — Question 2A
# Usage: ./ShellScripts/sysinfo.sh

echo "=============================================="
echo "System Information Report"
echo "Name: Vedant Bhardwaj"
echo "Roll Number: 2601730117"
echo "Date: $(date)"
echo "=============================================="
echo ""
echo "CPU Information:"
echo "--------------"
CPU_MODEL=$(grep -m 1 "model name" /proc/cpuinfo | cut -d ':' -f 2 | sed 's/^ *//')
CPU_CORES=$(nproc)
echo "CPU Model: $CPU_MODEL"
echo "Number of Cores: $CPU_CORES"
echo ""
echo "Memory Information:"
echo "-------------------"
free -h | awk 'NR==1 {print "             "$0} NR==2 {print "Memory: Total = "$2", Used = "$3", Free = "$4}'
echo ""
echo "Top 3 Processes by CPU Usage:"
echo "-----------------------------"
ps aux --sort=-%cpu | head -4
echo ""
echo "=============================================="
echo "Report generated successfully."
echo "=============================================="
