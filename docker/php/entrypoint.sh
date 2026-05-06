#!/bin/sh
composer install
npm install
npm run dev -- --host &
exec php-fpm
