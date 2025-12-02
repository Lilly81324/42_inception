#!/bin/bash

# Must be run after Image Creation, as Volumes overwrite created folders
chown -R mysql:mysql /var/lib/mysql
# Set the values to your liking
export db_name=test_base
export db_user=test_user
export db_pwd=pwd123
export db_root_pwd=12345

echo "CREATE DATABASE IF NOT EXISTS $db_name ;" > db1.sql
echo "CREATE USER IF NOT EXISTS '$db_user'@'%' IDENTIFIED BY '$db_pwd' ;" >> db1.sql
echo "GRANT ALL PRIVILEGES ON $db_name.* TO '$db_user'@'%' ;" >> db1.sql
echo "ALTER USER 'root'@'localhost' IDENTIFIED BY '$db_root_pwd' ;" >> db1.sql
echo "FLUSH PRIVILEGES;" >> db1.sql

mysqld --init-file=/var/simple/init.sql