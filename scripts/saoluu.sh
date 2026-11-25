
#!/bin/bash

BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"

DATA="$BASE_DIR/data"
BACKUP="$BASE_DIR/backup"
LOG="$BASE_DIR/logs/backup.log"

mkdir -p "$BACKUP" "$BASE_DIR/logs"

if [ ! -d "$DATA" ]; then
    echo "Khong ton tai thu muc data"
    echo "$(date) | THAT BAI | Khong co data" >> "$LOG"
    exit 1
fi

TENFILE="backup_$(date +%Y%m%d_%H%M%S).tar.gz"

if tar -czf "$BACKUP/$TENFILE" -C "$BASE_DIR" data &&
   tar -tzf "$BACKUP/$TENFILE" >/dev/null 2>&1; then

    TRANGTHAI="THANH CONG"
    echo "Sao luu thanh cong!"
else
    TRANGTHAI="THAT BAI"
    echo "Sao luu that bai!"
fi

echo "$(date) | $TENFILE | $TRANGTHAI" >> "$LOG"

echo "Danh sach file sao luu:"
ls -lh "$BACKUP"

