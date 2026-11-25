#!/bin/bash

BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
LOG="$BASE_DIR/logs/hethong.log"

{
    echo "===== KIEM TRA HE THONG ====="
    echo "Nguoi dung: $(whoami)"
    echo "May tinh: $(hostname)"
    echo "Ngay gio: $(date)"
    echo "Kernel: $(uname -r)"

    echo "===== RAM ====="
    free -h

    echo "===== O DIA ====="
    df -h

    echo "===== KIEM TRA MANG ====="

    if ping -c 4 -W 3 google.com.vn >/dev/null 2>&1
    then
        echo "Co ket noi mang"
    else
        echo "Khong xac nhan duoc ket noi mang"
    fi

} 2>&1 | tee -a "$LOG"
