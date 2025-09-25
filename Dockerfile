# Use official PHP image
FROM php:8.3-fpm

# Nginx o'rnatish
RUN apt-get update && apt-get install -y nginx

# Install dependencies
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    zip \
    git \
    libpq-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install gd pdo pdo_mysql pdo_pgsql

# Set working directory
WORKDIR /var/www/laravel-11-architecture

# Laravel uchun kerakli ruxsatlarni o'rnatish
RUN chown -R www-data:www-data /var/www/laravel-11-architecture
RUN #chmod -R 775 /var/www/laravel-11-architecture/storage
RUN #chmod -R 775 /var/www/laravel-11-architecture/bootstrap/cache

# Nginx konfiguratsiyasini kiritish
COPY laravel-11-architecture.conf /etc/nginx/sites-available/default

# Portni ochish
EXPOSE 90

# Nginx va PHP-FPMni ishga tushirish
CMD ["sh", "-c", "service nginx start && php-fpm"]
