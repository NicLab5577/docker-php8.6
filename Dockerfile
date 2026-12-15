FROM php:8.6-apache

RUN a2enmod rewrite

RUN apt-get update && apt-get install -y --no-install-recommends \
    nano vim wget unzip zip \
    libzip-dev zlib1g-dev \
    libicu-dev \
    libpng-dev libjpeg62-turbo-dev libfreetype6-dev \
    libwebp-dev libavif-dev \
    default-mysql-client \
    cron \
    pkg-config \
    && docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp --with-avif \
    && docker-php-ext-configure mbstring --disable-mbregex \
    && docker-php-ext-install -j$(nproc) \
    pdo_mysql mysqli intl zip gd mbstring exif bcmath \
    && rm -rf /var/lib/apt/lists/*

# PECL の後継ツール PIE（imagick / xdebug の対応版が出たらこれで入れる）
COPY --from=ghcr.io/php/pie:bin /pie /usr/bin/pie

RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer
ENV COMPOSER_ALLOW_SUPERUSER=1