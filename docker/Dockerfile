# PHP 5.6 was the production line in Dec 2015 (PHP 7.0, released 2015-12-03,
# removed the mysql_* functions this code relies on).
FROM php:5.6-apache

# Debian stretch is EOL -> use archive.debian.org. Its signing keys have expired,
# so the archive is marked trusted (acceptable for a local, throwaway dev image).
RUN echo 'deb [trusted=yes] http://archive.debian.org/debian stretch main' > /etc/apt/sources.list \
 && apt-get update \
 && apt-get install -y --no-install-recommends \
      libpng-dev libjpeg-dev libfreetype6-dev libmcrypt-dev libcurl4-openssl-dev \
 && rm -rf /var/lib/apt/lists/* \
 && docker-php-ext-configure gd --with-png-dir=/usr --with-jpeg-dir=/usr --with-freetype-dir=/usr \
 && docker-php-ext-install -j"$(nproc)" mysql mysqli gd bcmath mbstring mcrypt curl \
 && a2enmod rewrite env deflate

# Give www-data the host user's uid/gid, so Apache can read the bind-mounted
# files (some synced images are not world-readable, e.g. mode 750).
ARG UID=1000
ARG GID=1000
RUN groupmod -o -g "$GID" www-data && usermod -o -u "$UID" -g "$GID" www-data

COPY php.ini /usr/local/etc/php/conf.d/florensia.ini
COPY apache.conf /etc/apache2/sites-available/000-default.conf

WORKDIR /var/www/florensia
