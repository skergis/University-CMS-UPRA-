#!/bin/bash
echo
echo "=================================================="
echo "   UNIVERSITY CMS - DATABASE SETUP"
echo "=================================================="
echo
echo "This will set up the database for the University CMS."
echo "Make sure MySQL Server is installed and running!"
echo

read -p "Enter MySQL username [root]: " mysql_user
mysql_user=${mysql_user:-root}

read -s -p "Enter MySQL password: " mysql_password
echo

echo
echo "Step 1: Creating database..."
mysql -u $mysql_user -p$mysql_password -e "CREATE DATABASE IF NOT EXISTS university;" 2>/dev/null
if [ $? -ne 0 ]; then
    echo "ERROR: Cannot connect to MySQL. Please check:"
    echo "   - Is MySQL Server running?"
    echo "   - Are your username and password correct?"
    read -p "Press enter to continue"
    exit 1
fi

echo "Step 2: Loading database structure and data..."
mysql -u $mysql_user -p$mysql_password university < university_database.sql 2>/dev/null
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to load database data"
    read -p "Press enter to continue"
    exit 1
fi

echo
echo "SUCCESS: Database setup complete!"
echo
echo "Default login accounts created:"
echo
echo "ADMINISTRATOR:"
echo "  Username: admin"
echo "  Password: admin123"
echo
echo "STUDENT:"
echo "  Username: RyanS"
echo "  Password: password"
echo
echo "TEACHER:"
echo "  Username: Teacher"
echo "  Password: teacher"
echo
echo "Next steps:"
echo "1. Edit config.properties with your MySQL password"
echo "2. Run: java -jar UniversityCMS.jar"
echo
read -p "Press enter to continue"