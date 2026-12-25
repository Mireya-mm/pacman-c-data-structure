@echo off
cd /d "%~dp0"

set "GCC="
for %%G in (gcc.exe) do set "GCC=%%~$PATH:G"
if not defined GCC if exist "D:\mingw32\bin\gcc.exe" set "GCC=D:\mingw32\bin\gcc.exe"
if not defined GCC if exist "C:\MinGW\bin\gcc.exe" set "GCC=C:\MinGW\bin\gcc.exe"
if not defined GCC if exist "C:\Program Files\CodeBlocks\MinGW\bin\gcc.exe" set "GCC=C:\Program Files\CodeBlocks\MinGW\bin\gcc.exe"
if not defined GCC if exist "C:\Program Files (x86)\CodeBlocks\MinGW\bin\gcc.exe" set "GCC=C:\Program Files (x86)\CodeBlocks\MinGW\bin\gcc.exe"

if not defined GCC (
    echo [ERROR] gcc.exe not found. Please add MinGW to PATH.
    pause
    exit /b 1
)
for %%D in ("%GCC%") do set "GCCDIR=%%~dpD"
set "PATH=%GCCDIR%;%PATH%"

"%GCC%" -std=c11 -Wall -Wextra -O2 pacman.c -o pacman.exe
if errorlevel 1 (
    echo [ERROR] Compilation failed.
    pause
    exit /b 1
)
echo Build succeeded: pacman.exe
start "Pacman" "%~dp0pacman.exe" %*
exit /b 0
