#!/bin/bash

set -e

MYSQL_ROOT_PASSWORD=$(cat "$MYSQL_ROOT_PASSWORD_PATH")
MYSQL_PASSWORD=$(cat "$MYSQL_PASSWORD_PATH")

RED="\033[0;31m"
RESET="\033[0m"

echo -e "${RED}HELLOOOOOOOOOOO ${MYSQL_ROOT_PASSWORD}${RESET}"

mysqld_safe --user=mysql &

until mysqladmin ping -u root >/dev/null 2>&1; do
	sleep 1
done 

if [ ! -d "/var/lib/mysql/${MYSQL_DATABASE}" ]; then
	mysql -u root -e \
	"ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';"

	mysql -u root -p"${MYSQL_ROOT_PASSWORD}" -e \
	"CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE};"

	mysql -u root -p"${MYSQL_ROOT_PASSWORD}" -e \
	"CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';"

	mysql -u root -p"${MYSQL_ROOT_PASSWORD}" -e \
	"GRANT ALL PRIVILEGES ON ${MYSQL_DATABASE}.* TO '${MYSQL_USER}'@'%';"

	mysql -u root -p"${MYSQL_ROOT_PASSWORD}" -e \
	"FLUSH PRIVILEGES;"
fi

mysqladmin -u root -p"${MYSQL_ROOT_PASSWORD}" shutdown

exec mysqld --user=mysql --console

