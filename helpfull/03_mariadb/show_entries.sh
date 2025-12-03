#!/bin/bash
export user=test_user
export password=pwd123
export database_name=test_base
export input_script=show_entry.sql

mariadb --user=$user --password=$password $database_name < $input_script