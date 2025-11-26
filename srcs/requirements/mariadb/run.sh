#!/bin/bash

envsubst < /var/simple/template.sql > /var/simple/init.sql
exec mysqld --init-file=/var/simple/init.sql