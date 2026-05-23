FROM debian:bookworm

RUN apt-get update && apt-get install -y \
	php-fpm \
	php-mysql \
	php-xml \
	php-mbstring \
	php-curl \
	mariadb-client \
	curl \
	bash \
	&& apt-get clean \
	&& rm -rf /var/lib/apt/lists/* \
	&& mkdir -p /var/www/html /run/php \
	&& chmod -R 755 /var/www/html

WORKDIR /var/www/html

RUN sed -i 's|listen = /run/php/php8.2-fpm.sock|listen = 9000|' \
	/etc/php/8.2/fpm/pool.d/www.conf

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
	&& chmod +x wp-cli.phar \
	&& mv wp-cli.phar /usr/local/bin/wp

COPY ./init.sh /init.sh

RUN chmod +x /init.sh

EXPOSE 9000

ENTRYPOINT ["/init.sh"]
