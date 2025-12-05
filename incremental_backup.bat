@echo off
title INCREMENTAL BACKUP
echo ===========================
echo      INCREMENTAL BACKUP
echo ===========================
echo.

set "sumber=%USERPROFILE%\Desktop\simulasidriveD"
set "tujuan=%USERPROFILE%\Desktop\SimulasiDrive_C\IncrementalBackup"

mkdir "%tujuan%" >nul 2>&1

echo Sumber : %sumber%
echo Tujuan : %tujuan%
echo.
echo Menyalin HANYA file yang baru / berubah...
xcopy "%sumber%" "%tujuan%" /E /H /C /I /Y /D

echo.
echo INCREMENTAL BACKUP SELESAI.
start "" "%tujuan%"
pause