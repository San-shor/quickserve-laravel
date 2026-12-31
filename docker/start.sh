#!/bin/sh
set -e
echo "Listen ${PORT}" > /etc/apache2/ports.conf
php artisan config:cache
php artisan route:cache
php artisan migrate --force
chown -R www-data:www-data storage bootstrap/cache
exec apache2-foreground
