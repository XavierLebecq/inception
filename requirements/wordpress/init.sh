#!/bin/bash

set -e

MYSQL_PASSWORD=$(cat "$MYSQL_PASSWORD_PATH")
WP_ADMIN_PASSWORD=$(cat "$WP_ADMIN_PASSWORD_PATH")
WP_USER_PASSWORD=$(cat "$WP_USER_PASSWORD_PATH")

until mysqladmin ping -h mariadb -u "$MYSQL_USER" -p"$MYSQL_PASSWORD" >/dev/null 2>&1; do
		sleep 1
done

if [ ! -f /var/www/html/wp-config.php ]; then
	wp core download --path=/var/www/html --allow-root

	wp config create \
		--path=/var/www/html \
		--dbname="$MYSQL_DATABASE" \
		--dbuser="$MYSQL_USER" \
		--dbpass="$MYSQL_PASSWORD" \
		--dbhost="mariadb" \
		--allow-root

	wp core install \
		--path=/var/www/html \
		--url="https://${DOMAIN_NAME}" \
		--title="$WP_TITLE" \
		--admin_user="$WP_ADMIN_USER" \
		--admin_password="$WP_ADMIN_PASSWORD" \
		--admin_email="$WP_ADMIN_EMAIL" \
		--allow-root

	wp user create "$WP_USER" "$WP_USER_EMAIL" \
		--path=/var/www/html \
		--role=author \
		--user_pass="$WP_USER_PASSWORD" \
		--allow-root
fi

exec php-fpm8.2 -F
