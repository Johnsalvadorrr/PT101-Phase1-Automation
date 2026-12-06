#!/bin/bash

LOG_DIR="/app/sys_monitor/logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/student_diag.log"

while true; do
    clear
    echo "===================================================="
    echo "CONTAINERIZED PLATFORM ADMINISTRATION ENVIRONMENT (ALPINE OS)"
    echo "Status: Active | Thread Services: Healthy | DMA Routing: Enabled"
    echo "===================================================="
    echo "1) Network Interface Monitor (ip addr / ping)"
    echo "2) Container Process & Thread Manager (ps -ef)"
    echo "3) Run Batch Diagnostic Log (ls / cp)"
    echo "4) Clean Backup Logs (rm)"
    echo "5) Exit"
    echo "===================================================="
    read -p "Select Option: " CHOICE

    case $CHOICE in
        1)
            echo "--- NETWORK CONFIGURATION ---"
            ip addr
            ping -c 3 google.com
            echo "[INFO] Network checked at $(date)" >> "$LOG_FILE"
            read -p "Press Enter to continue..."
            ;;
        2)
            echo "--- ACTIVE PROCESSES & THREADS ---"
            ps -ef
            echo "[INFO] Process snapshot captured at $(date)" >> "$LOG_FILE"
            read -p "Press Enter to continue..."
            ;;
        3)
            echo "--- GENERATING & BACKING UP LOG ---"
            ls -la "$LOG_DIR"
            mkdir -p "$LOG_DIR/backup"
            cp "$LOG_FILE" "$LOG_DIR/backup/sys_diag_backup.log" 2>/dev/null
            echo "[+] Diagnostic log backed up to $LOG_DIR/backup/"
            read -p "Press Enter to continue..."
            ;;
        4)
            rm -f "$LOG_DIR/backup/sys_diag_backup.log"
            echo "[+] Backup logs cleaned."
            read -p "Press Enter to continue..."
            ;;
        5)
            echo "Exiting container utility..."
            exit 0
            ;;
        *)
            echo "[!] Invalid option."
            sleep 1
            ;;
    esac
done
