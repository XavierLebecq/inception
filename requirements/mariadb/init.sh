#!/bin/bash

set -e

MYSQL_ROOT_PASSWORD=$(cat $MYSQL_ROOT_PASSWORD_PATH)
MYSQL_PASSWORD=$(cat $MYSQL_PASSWORD_PATH)

mysqld_safe &

until mys
