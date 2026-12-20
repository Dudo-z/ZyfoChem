@echo off
setlocal
cd /d "%~dp0"
title ZyfoChem 1.1.1
if not exist "ZyfoLocal.exe" (
 echo Please extract the complete portable ZIP first.
 pause
 exit /b 1
)
"ZyfoLocal.exe"
if errorlevel 1 pause
