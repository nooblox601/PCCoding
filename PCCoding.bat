@echo off
setlocal
title PCCoding 1.0.1
cd /d "%~dp0"
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0PCCoding.ps1"
if errorlevel 1 (
 echo.
 echo PCCoding stopped with an error.
 pause
)
