#!/bin/bash

log_file=log.txt

cpu_usage="$(top -bn 1 | grep "Cpu(s)" | awk -F',' '{print 100 - $4 "%"}')"

memory_usage="$(free -h | grep "Mem" | awk '{print "Total: " $2, "Used: " $3, "Free: "  $4}')"

disk_usage="$(df -h / | awk 'NR==2 {print $3 " out of " $2}')"

processes="$(ps -eo pid,comm,%mem --sort=-%mem | head -6)"

{
echo "CPU usage: $cpu_usage"
echo "Memory usage: $memory_usage"
echo "Disk usage: $disk_usage"
echo "Top 5 processes by memory"
echo "$processes"
echo "Timestamp: $(date)"
} > "$log_file"
