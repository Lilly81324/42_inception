#!/bin/bash

# Must be run after Image Creation, as Volumes overwrite created folders
chown -R mysql:mysql /var/lib/mysql

# Substitution happens here, because Enviroment Variables are only
# accessible in runtime, not compile time
echo "ALTER USER 'root'@'localhost' IDENTIFIED BY '$MDB_ROOT_PASSWORD' ;" > ./var/simple/init.sql
echo "DELETE FROM mysql.user WHERE User = '';" >> ./var/simple/init.sql
echo "DELETE FROM mysql.user WHERE User='root' AND Host NOT in ('localhost', '127.0.0.1', '::1');" >> ./var/simple/init.sql
echo "DROP DATABASE IF EXISTS test;" >> ./var/simple/init.sql
echo "FLUSH PRIVILEGES;" >> ./var/simple/init.sql
echo "CREATE DATABASE IF NOT EXISTS $MDB_DATABASE ;" >> ./var/simple/init.sql
echo "CREATE USER IF NOT EXISTS '$MDB_USER' IDENTIFIED BY '$MDB_PASSWORD' ;" >> ./var/simple/init.sql
echo "GRANT ALL PRIVILEGES ON $MDB_DATABASE.* TO '$MDB_USER' ;" >> ./var/simple/init.sql
echo "FLUSH PRIVILEGES;" >> ./var/simple/init.sql

mysqld --init-file=/var/simple/init.sql