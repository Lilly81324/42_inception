#!/bin/bash
# This is a custom MariaDB Installation Script, based on
# https://mariadb.com/docs/platform/mariadb-platform-quickstart-guides/security

# Prepare a blank sql file to work with
target="init.sql"
touch $target

# Set root password
echo "ALTER USER 'root'@'localhost' IDENTIFIED BY $MARIADB_ROOT_PASSWORD;" >> $target

# Remove anonymous users 
# Is it User.User, or User.user?
echo "DELETE FROM mysql.user WHERE User = '';" >> $target

# Remove all root users, that are not localhost -> disabling root access from other machines
echo "DELETE FROM mysql.user WHERE User='root' AND Host NOT in ('localhost', '127.0.0.1', '::1');" >> $target

# Delete automatically created test database for security
echo "DROP DATABASE IF EXISTS test;" >> $target

# Reload Privileges to ensure changes are applied
echo "FLUSH PRIVILEGES;" >> $target

# Now after startup, make our Inception Database

# Create our Database we want to use
echo "CREATE DATABASE IF NOT EXISTS $MDB_DATABASE;" >> $target
echo "CREATE USER IF NOT EXISTS $MDB_USER IDENTIFIED BY $MDB_PASSWORD;" >> $target
echo "GRANT ALL PRIVILEGES ON $MDB_DATABASE.* TO $MDB_USER;" >> $target
