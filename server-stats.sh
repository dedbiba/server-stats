#!/bin/bash

echo "=== Статистика сервера ==="

echo "--- Использование ЦП ---"
top -bn1 | grep "Cpu(s)" | awk '{print "Загрузка: " $2 + $4 "%"}'

echo "--- Использование памяти ---"
free -m | awk 'NR==2{printf "Использовано: %s MB из %s MB (%.2f%%)\n", $3, $2, $3*100/$2}'

echo "--- Использование диска ---"
df -h / | awk 'NR==2{printf "Использовано: %s из %s (%s)\n", $3, $2, $5}'

echo "--- Топ-5 процессов по ЦП ---"
ps -eo pid,cmd,%cpu --sort=-%cpu | head -6

echo "--- Топ-5 процессов по памяти ---"
ps -eo pid,cmd,%mem --sort=-%mem | head -6

echo "--- Версия ОС ---"
cat /etc/os-release | grep "PRETTY_NAME" | cut -d '"' -f 2

echo "--- Время работы сервера ---"
uptime -p

echo "--- Средняя загрузка (1, 5, 15 минут) ---"
uptime | awk -F'load average:' '{print $2}'

echo "--- Кто сейчас в системе ---"
who