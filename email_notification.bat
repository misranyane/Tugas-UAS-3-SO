@echo off
title EMAIL NOTIFICATION (SIMULASI)
echo ===========================
echo      EMAIL NOTIFICATION
echo ===========================
echo.

set "notif=%USERPROFILE%\Desktop\Backup_Notification.txt"

echo Backup selesai pada %date% %time% > "%notif%"
echo Detail:
echo  - Sumber : %USERPROFILE%\Desktop\simulasidriveD >> "%notif%"
echo  - Tujuan : %USERPROFILE%\Desktop\SimulasiDrive_C >> "%notif%"

echo Notifikasi backup dibuat di:
echo %notif%
echo.

start "" "%notif%"
pause