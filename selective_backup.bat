@echo off
title SELECTIVE BACKUP
echo ===========================
echo        SELECTIVE BACKUP
echo ===========================
echo.

echo Pilih folder SUMBER:
echo 1. simulasidriveD (default di Desktop)
echo 2. Masukkan folder sendiri (custom path)
echo.
set /p pilihan="Masukkan pilihan (1/2): "

if "%pilihan%"=="1" (
    set "sumber=%USERPROFILE%\Desktop\simulasidriveD"
) else (
    echo Contoh path: D:\Data\Proyek
    set /p sumber="Masukkan path folder sumber: "
)

set "tujuan=%USERPROFILE%\Desktop\SimulasiDrive_C"
set "backup_folder=SelectiveBackup_%date:/=-%"
set "dest=%tujuan%\%backup_folder%"

mkdir "%dest%" >nul 2>&1

echo.
echo Sumber : %sumber%
echo Tujuan : %dest%
echo.
echo Menyalin data...
xcopy "%sumber%" "%dest%" /E /H /C /I /Y

echo.
echo SELECTIVE BACKUP SELESAI.
start "" "%dest%"
pause