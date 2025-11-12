#!/bin/bash
touch report.txt
echo "--- Laporan File Sistem ---" > report.txt
echo "===========================" >> report.txt
echo "" >> report.txt
echo "Jumlah File di Setiap Folder : " >> report.txt
ls -R | grep ":$" | wc -l >> report.txt

echo "" >> report.txt
echo "Ukuran Total Direktori (dalam KB) : " >> report.txt
du -sh * >> report.txt

echo "" >> report.txt
echo "Jumlah Total Baris Dalam Semua File Teks : " >> report.txt
find documents -type f -name " *.txt" -exec wc -l {} + >> report.txt

echo "" >> report.txt
echo "Jumlah Total Baris Dalalam Semua File Image : " >> report.txt
find documents -type f -name " *.jpg" -exec wc -l {} + >> report.txt

echo "" >> report.txt
echo "Jumlah Total Baris Dalam Semua File Archives : " >> report.txt
find documents -type f -name " *.zip" -exec wc -l {} + >> report.txt

echo "" >> report.txt
echo "Selesai membuat laporan!"
