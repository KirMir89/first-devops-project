#1/usr/bin/env bash
set -e

echo "Обновление списка пакетов..."
sudo apt-get update -y

echo "Установка базовых инструментов (git, curl)..."
sudo apt-get install -y git curl ca-certificates

if ! command -v docker &> /dev/null; then
    echo "Установка Docker..."
    curl -fsSL http://docker.com | sh
else
    echo "Docker уже установлен."
fi

echo "Установка успешно завершена!"
