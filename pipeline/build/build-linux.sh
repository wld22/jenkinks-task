#!/bin/bash

# Зупинити скрипт при помилці
set -e

echo "=== Початок збірки для Linux ==="

# Створити директорію для артефактів
mkdir -p build

# Припустимо, що це компіляція Go / Java / C++ / інше
# Замініть нижче на ваші реальні команди збірки

# Приклад для Go:
# go build -o build/my-app ./cmd/my-app

# Приклад для Java (Maven):
# mvn clean package -DskipTests

# Приклад для C++:
# g++ -o build/my-app src/main.cpp

echo "=== Збірка завершена успішно ==="
