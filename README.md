# Automated RHEL 10 System Health & Telemetry Monitor

## Overview
A lightweight Bash monitoring script built and tested on Red Hat Enterprise Linux (RHEL) 10 (`linuxlearner`) to automatically audit storage utilization, memory usage, network interface states, critical daemon status, and recent system errors.

## What It Checks
* **Storage Utilization (`df -h`):** Monitors root (`/dev/mapper/rhel-root`) and `/boot` filesystem capacity.
* **Memory & Swap (`free -m`):** Tracks available RAM and swap allocation.
* **Network Interfaces (`ip -br a`):** Verifies active link states and IP addressing (`ens160`) using modern `iproute2` tooling.
* **Core Services (`systemctl is-active`):** Confirms `sshd`, `firewalld`, and `chronyd` are running.
* **System Error Logs (`journalctl -p err`):** Captures recent error-level system events without manual log-hunting.

## Automation (`cron`)
Scheduled via `crontab` (`0 * * * *`) to run automatically at the top of every hour and output timestamped telemetry reports (`sample_health_report.log`).
