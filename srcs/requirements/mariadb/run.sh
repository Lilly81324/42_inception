#!/bin/bash

# Must be run after Image Creation, as Volumes overwrite created folders
chown -R mysql:mysql /var/lib/mysql

# Substitution happens here, because Enviroment Variables are only
# accessible in runtime, not compile time
envsubst < /var/simple/template.sql > /var/simple/init.sql

mysqld --init-file=/var/simple/init.sql