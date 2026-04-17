@echo off
chcp 65001 >nul
echo.
echo ==================================================
echo    UNIVERSITY CMS - DATABASE SETUP
echo ==================================================
echo.
echo This will set up the database for the University CMS.
echo Make sure MySQL Server is installed and running!
echo.

set /p mysql_user="Enter MySQL username [root]: "
if "%mysql_user%"=="" set mysql_user=root

set /p mysql_password="Enter MySQL password: "

echo.
echo Step 1: Creating database...
mysql -u %mysql_user% -p%mysql_password% -e "CREATE DATABASE IF NOT EXISTS university;" 2>nul
if errorlevel 1 (
    echo ERROR: Cannot connect to MySQL. Please check:
    echo    - Is MySQL Server running?
    echo    - Are your username and password correct?
    pause
    exit /b 1
)

echo Step 2: Loading database structure and data...
mysql -u %mysql_user% -p%mysql_password% university < university_database.sql 2>nul
if errorlevel 1 (
    echo ERROR: Failed to load database data
    pause
    exit /b 1
)

echo.
echo SUCCESS: Database setup complete!
echo.
echo Default login accounts created:
echo.
echo ADMINISTRATOR:
echo   Username: admin
echo   Password: admin123
echo.
echo STUDENT: 
echo   Username: RyanS  
echo   Password: password
echo.
echo TEACHER:
echo   Username: Teacher
echo   Password: teacher
echo.
echo Next steps:
echo 1. Edit config.properties with your MySQL password
echo 2. Double-click UniversityCMS.jar to start the application
echo.
pause