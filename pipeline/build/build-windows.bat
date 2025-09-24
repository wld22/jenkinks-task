@echo off
setlocal enabledelayedexpansion

echo === Початок збірки для Windows ===

:: Створити директорію для артефактів, якщо її ще немає
if not exist build (
    mkdir build
)

:: Приклад для C++:
:: cl /EHsc src\main.cpp /Fe:build\my-app.exe

:: Приклад для .NET:
:: dotnet build MyProject.sln -c Release -o build

:: Приклад для Node.js (збірка Webpack):
:: call npm install
:: call npm run build

echo === Збірка завершена успішно ===
endlocal
