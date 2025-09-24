#!/bin/bash

# Зупинити скрипт при помилці
set -e

echo "=== Запуск тестів ==="

# === Приклади команд для різних мов/середовищ ===

# Приклад для Python (pytest):
# pip install -r requirements.txt
# pytest tests/

# Приклад для Node.js (Jest або Mocha):
# npm install
# npm test

# Приклад для Go:
# go test ./...

# Приклад для Java (Maven):
# mvn test

# Приклад для C++ (CTest або g++ з тестами):
# ctest .
# або
# g++ -o tests/test_runner tests/test_main.cpp
# ./tests/test_runner

echo "=== Тести завершені успішно ==="





