@echo off
setlocal
where gcc >nul 2>nul
if errorlevel 1 (
    if exist "C:\MinGW\bin\gcc.exe" set "PATH=C:\MinGW\bin;%PATH%"
    if exist "C:\Program Files\CodeBlocks\MinGW\bin\gcc.exe" set "PATH=C:\Program Files\CodeBlocks\MinGW\bin;%PATH%"
    if exist "C:\Program Files (x86)\CodeBlocks\MinGW\bin\gcc.exe" set "PATH=C:\Program Files (x86)\CodeBlocks\MinGW\bin;%PATH%"
)
gcc -std=c11 -Wall -Wextra -O2 pacman.c -o pacman.exe
if errorlevel 1 (
    echo Build failed.
    exit /b 1
)
echo Build succeeded: pacman.exe
pacman.exe
