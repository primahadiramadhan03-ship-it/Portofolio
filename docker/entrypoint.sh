#!/bin/bash
set -e

echo "Starting deployment entrypoint..."

# Ensure storage permissions (important when mounting Railway Volumes)
chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache || true
chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache || true

# Ensure no stale config cache before running migrations
php artisan config:clear || true

# Create storage symlink
php artisan storage:link || true

# Run migrations and seeders
if [ -n "$DB_HOST" ] || [ -n "$DATABASE_URL" ]; then
    echo "Running database migrations..."
    php artisan migrate --force
    echo "Running database seeders..."
    php artisan db:seed --force
fi

# Cache configurations for production performance
php artisan config:cache || true
php artisan route:cache || true
php artisan view:cache || true

echo "Starting services via Supervisor..."
exec /usr/bin/supervisord -c /etc/supervisor/supervisord.conf
