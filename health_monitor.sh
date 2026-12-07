#!/bin/bash
LOG_FILE="$HOME/projects/rhel-system-health-monitor/sample_health_report.log"
{
echo "========================="
echo "RHEL 10 SYSTEM HEALTH REPORT - $(date)"
echo "Hostname: $(hostname)"
echo "========================="

echo ""
echo "--- [1] DISK UTILIZATION  ---"
df -h / /boot

echo ""
echo "--- [2] MEMORY & SWAP USAGE ---"
free -m

echo ""
echo "--- [3] NETWORK INTERFACES ---"
ip -br a

echo ""
echo "---[4] CRITICAL SERVICES STATUS---"
systemctl is-active sshd firewalld chronyd

echo ""
echo "---[5] RECENT SYSTEM ERRORS---"
journalctl -p err -n 5 --no-pager

echo ""
} | tee "$LOG_FILE"

