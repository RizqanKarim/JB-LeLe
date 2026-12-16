#!/usr/bin/env sh
set -e

# Support dynamic PORT environment variable on Render
if [ -n "${PORT}" ] && [ "${PORT}" != "80" ]; then
    sed -ri -e "s/Listen 80/Listen ${PORT}/g" /etc/apache2/ports.conf
    sed -ri -e "s/<VirtualHost \*:80>/<VirtualHost *:${PORT}>/g" /etc/apache2/sites-available/*.conf
fi

# Cache configuration and routes for production performance
php artisan config:cache
php artisan route:cache

# Run database migrations automatically
php artisan migrate --force

# Start Apache in the foreground
exec apache2-foreground
