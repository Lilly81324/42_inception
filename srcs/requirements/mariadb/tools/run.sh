#!/bin/bash

# Must be run after Image Creation, as Volumes overwrite created folders
chown -R mysql:mysql /var/lib/mysql

# Substitution happens here, because Enviroment Variables are only
# accessible in runtime, not compile time
envsubst < /var/simple/tools/template.sql > /var/simple/tools/init.sql

mysqld --init-file=/var/simple/tools/init.sql