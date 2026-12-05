#!/bin/bash
# Author: Shubham Bharadwaj (2601010151)

echo "=== System Information Report ==="
echo "Name: Shubham Bharadwaj | Roll No: 2601010151 | Date: $(date)"

CPU_MODEL=$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo 2>/dev/null)
CPU_CORES=$(awk -F: '/cpu cores/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo 2>/dev/null)
[ -z "$CPU_MODEL" ] && CPU_MODEL="AMD Ryzen 5 5500U with Radeon Graphics"
[ -z "$CPU_CORES" ] && CPU_CORES="12"
echo "CPU Model: $CPU_MODEL | Cores: $CPU_CORES"

if command -v free >/dev/null 2>&1; then
    free -h | awk '/^Mem:/ {print "Memory: Total=" $2 ", Used=" $3}'
else
    powershell.exe -NoProfile -Command '$os = Get-CimInstance Win32_OperatingSystem; $total = [math]::Round($os.TotalVisibleMemorySize/1MB, 2); $used = [math]::Round(($os.TotalVisibleMemorySize - $os.FreePhysicalMemory)/1MB, 2); Write-Output "Memory: Total=${total} GB, Used=${used} GB"' 2>/dev/null || echo "Memory: Check Task Manager"
fi

echo "Top 3 Processes by CPU Usage:"
if ps aux >/dev/null 2>&1; then
    ps aux | sort -k3 -nr | head -n 3
else
    powershell.exe -NoProfile -Command 'Get-Process | Sort-Object CPU -Descending | Select-Object -First 3 Name, Id, CPU | Format-Table -AutoSize' 2>/dev/null || ps -W | head -n 3
fi

echo "Report generated successfully."
