# Web server image: PHP 8.3 + Apache with the application code bundled in
FROM php:8.3.1-apache

# MySQL driver for PHP
RUN docker-php-ext-install mysqli && docker-php-ext-enable mysqli

# Allow header() redirects after output has started
RUN echo "output_buffering=On" > /usr/local/etc/php/conf.d/buffering.ini

WORKDIR /var/www/html

# Application code
COPY app/ ./

# Response delay (seconds) applied by the home page; changed through the CI/CD pipeline
COPY RESPONSE_DELAY ./RESPONSE_DELAY

RUN chown -R www-data:www-data /var/www/html

EXPOSE 80
