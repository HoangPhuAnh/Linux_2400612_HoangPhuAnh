
#!/bin/bash

BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
DATA="$BASE_DIR/data/sinhvien.txt"

if [ ! -f "$DATA" ]; then
    echo "Khong tim thay file du lieu!"
    exit 1
fi

while true
do
    echo ""
    echo "===== CHUONG TRINH QUAN LY SINH VIEN ====="
    echo "1. Hien thi danh sach sinh vien"
    echo "2. Tim kiem sinh vien theo ma"
    echo "3. Thong ke sinh vien dat va khong dat"
    echo "4. Tinh diem trung binh"
    echo "5. Hien thi sinh vien co diem cao nhat"
    echo "6. Sap xep sinh vien theo diem giam dan"
    echo "0. Thoat chuong trinh"

    read -rp "Nhap lua chon: " chon

    case "$chon" in
        1)
            cat "$DATA"
            ;;
        2)
            read -rp "Nhap ma sinh vien: " ma
            if grep -i "^$ma," "$DATA"; then
                :
            else
                echo "Khong tim thay sinh vien!"
            fi
            ;;
        3)
            dat=$(awk -F',' '$3>=5 {n++} END {print n+0}' "$DATA")
            khongdat=$(awk -F',' '$3<5 {n++} END {print n+0}' "$DATA")
            echo "Sinh vien dat: $dat"
            echo "Sinh vien khong dat: $khongdat"
            ;;
        4)
            awk -F',' '{s+=$3; n++} END {
                if(n>0) printf "Diem trung binh: %.2f\n",s/n
            }' "$DATA"
            ;;
        5)
            sort -t',' -k3,3nr "$DATA" | head -1
            ;;
        6)
            sort -t',' -k3,3nr "$DATA"
            ;;
        0)
            echo "Thoat chuong trinh!"
            break
            ;;
        *)
            echo "Lua chon khong hop le!"
            ;;
    esac
done

