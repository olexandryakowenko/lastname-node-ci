#!/usr/bin/env bash

# Перевіряємо, чи передано ім'я користувача як перший аргумент.
if [[ $# -lt 1 ]]; then
    echo "Помилка: вкажіть ім'я користувача." >&2
    echo "Використання: $0 <ім'я_користувача>" >&2
    exit 1
fi

username="$1"

# Перевіряємо, чи існує користувач у системі.
if ! id "$username" >/dev/null 2>&1; then
    echo "Помилка: користувача '$username' не знайдено." >&2
    exit 1
fi

# Отримуємо UID для відбору процесів користувача на macOS і Linux.
user_id=$(id -u "$username") || {
    echo "Помилка: не вдалося визначити UID користувача '$username'." >&2
    exit 1
}

# Виводимо список процесів і залишаємо рядки з UID потрібного користувача.
echo "Активні процеси користувача '$username':"
ps -A -o uid,pid,ppid,%mem,%cpu,comm,args |
    awk -v uid="$user_id" 'NR == 1 { $1=""; sub(/^[[:space:]]+/, ""); print; next } $1 == uid { $1=""; sub(/^[[:space:]]+/, ""); print }'

# Рахуємо кількість процесів користувача за UID.
process_count=$(ps -A -o uid,pid | awk -v uid="$user_id" 'NR > 1 && $1 == uid { count++ } END { print count + 0 }')
echo
echo "Кількість активних процесів: $process_count"

# Виводимо попередження, якщо процесів більше ніж 50.
if (( process_count > 50 )); then
    echo "Попередження: у користувача '$username' більше ніж 50 активних процесів!" >&2
fi

# Зберігаємо три процеси з найбільшим використанням пам'яті.
log_file="top_proc_${username}.log"
{
    echo "Три найбільш ресурсомісткі за пам'яттю процеси користувача '$username'"
    echo "Сортування за %MEM у спадному порядку"
    echo "PID  %MEM  RSS(KB)  COMMAND"
    ps -A -o uid,pid,%mem,rss,comm |
        awk -v uid="$user_id" 'NR > 1 && $1 == uid { $1=""; sub(/^[[:space:]]+/, ""); print }' |
        sort -k 2,2 -nr |
        head -n 3
} > "$log_file"

# Повідомляємо, де збережено результат.
echo "Топ-3 процеси збережено у файл: $log_file"
