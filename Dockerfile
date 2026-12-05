FROM php:8.2-apache

RUN docker-php-ext-install mysqli pdo pdo_mysql \
    && printf '<Directory /var/www/html>\n    AllowOverride All\n</Directory>\n' > /etc/apache2/conf-available/estoque.conf \
    && a2enconf estoque

COPY . /var/www/html/
