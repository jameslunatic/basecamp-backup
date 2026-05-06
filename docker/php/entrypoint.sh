#!/bin/sh
rm -f /var/www/public/hot
composer install
exec php-fpm
