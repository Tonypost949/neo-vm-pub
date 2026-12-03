#!/usr/bin/env bash
# Prints the same style of stat sheet as the Muse "Neo's virtual machine" page.
set -uo pipefail

cpu_model=$(awk -F': ' '/model name/{print $2; exit}' /proc/cpuinfo)
vcpu=$(nproc)
mem_total=$(free -g | awk '/^Mem:/{print $2}')
mem_avail=$(free -g | awk '/^Mem:/{print $7}')
swap_total=$(free -g | awk '/^Swap:/{print $2}')
disk_total=$(df -h / | awk 'NR==2{print $2}')
disk_used=$(df -h / | awk 'NR==2{print $3}')
disk_free=$(df -h / | awk 'NR==2{print $4}')
disk_pct=$(df -h / | awk 'NR==2{print $5}')
distro=$(grep PRETTY_NAME /etc/os-release | cut -d'"' -f2)
kernel=$(uname -r)
uptime_h=$(awk '{printf "%.1f", $1/3600}' /proc/uptime)

printf '%-14s %s\n' 'CPU'       "$vcpu vCPU  ($cpu_model)"
printf '%-14s %s\n' 'RAM'       "${mem_total} GiB total, ${mem_avail} GiB available"
printf '%-14s %s\n' 'SWAP'      "${swap_total} GiB"
printf '%-14s %s\n' 'DISK'      "${disk_used} used / ${disk_total} total (${disk_pct}), ${disk_free} free"
printf '%-14s %s\n' 'OS'        "$distro"
printf '%-14s %s\n' 'KERNEL'    "$kernel"
printf '%-14s %s\n' 'UPTIME'    "${uptime_h} h"
printf '%-14s %s\n' 'GPU'       "$(command -v nvidia-smi >/dev/null 2>&1 && nvidia-smi --query-gpu=name --format=csv,noheader || echo 'none')"
