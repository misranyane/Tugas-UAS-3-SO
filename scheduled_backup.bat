@echo off
title SCHEDULED BACKUP
echo ===========================
echo       SCHEDULED BACKUP
echo ===========================
echo.

set "sumber=%USERPROFILE%\Desktop\simulasidriveD"
set "tujuan=%USERPROFILE%\Desktop\SimulasiDrive_C\ScheduledBackup"

mkdir "%tujuan%" >nul 2>&1

set /p interval="Backup tiap berapa detik? (misal 60): "

echo.
echo Tekan CTRL + C lalu Y untuk berhenti.
echo.

:loop
echo [%time%] Mulai backup...
xcopy "%sumber%" "%tujuan%" /E /H /C /I /Y /D >nul
echo [%time%] Backup selesai. Menunggu %interval% detik...
timeout /t %interval% >nul
goto loop