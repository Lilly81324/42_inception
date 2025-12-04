#!/bin/bash

# Substitute Enviroment Variables at runtime for security
# Need to declare, which to replace, 
# cause we dont want to replace $table_prefix
envsubst '$MDB_DATABASE $MDB_USER $MDB_PASSWORD $MDB_NAME $MDB_PORT' < ./tools/template.php > ./wordpress/wp-config.php

# Run in foreground
php-fpm8.2 -F