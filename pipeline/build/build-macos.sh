#!/bin/bash

# Зупинити скрипт при будь-якій помилці
set -e

echo "=== Початок збірки для macOS ==="

# Створити директорію для артефактів
mkdir -p build

# === Приклади команд для різних стеків ===

# Приклад для C++ (з використанням clang):
# clang++ -std=c++17 -o build/my-app src/main.cpp

# Приклад для Swift:
# swiftc -o build/my-app src/main.swift

# Приклад для Python (упакувати як zip або .app, якщо треба):
# zip -r build/my-app.zip src/

# Приклад для Node.js:
# npm install
# npm run build

echo "=== Збірка для macOS завершена успішно ==="
