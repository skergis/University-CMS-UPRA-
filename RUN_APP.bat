@echo off
chcp 65001 >nul
title University CMS
echo ========================================
echo    University Course Management System
echo ========================================
echo.
echo Starting application...

:: Change to script directory
cd /d "%~dp0"

:: Check if Java is installed
java -version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Java is not installed or not in PATH
    echo Please install Java from https://java.com
    pause
    exit /b 1
)

:: Check if JAR file exists
if not exist "UniversityCMS.jar" (
    echo ERROR: UniversityCMS.jar not found!
    echo Please make sure the JAR file is in the same folder
    dir *.jar
    pause
    exit /b 1
)

echo Java found, starting application...
echo.

:: Run the application
java -jar UniversityCMS.jar

:: Pause to see any error messages
echo.
echo ========================================
echo Application closed. Exit code: %errorlevel%
echo ========================================
pause