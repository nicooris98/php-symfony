FROM php:7.4-fpm

RUN apt-get update && apt-get install -y \
    libaio1 unzip wget build-essential libxml2-dev libzip-dev libonig-dev \
 && rm -rf /var/lib/apt/lists/*

# --- Copiar y descomprimir Oracle Instant Client ---
COPY instantclient/ /opt/oracle/instantclient/
RUN cd /opt/oracle/instantclient \
 && unzip -o instantclient-basiclite-linux.x64-*.zip || true \
 && unzip -o instantclient-sdk-linux.x64-*.zip || true \
 && rm -f instantclient-basiclite-linux.x64-*.zip instantclient-sdk-linux.x64-*.zip

# --- Instalar Oracle OCI8 manualmente (compatible con PHP 7.4) ---
RUN set -eux; \
    cd /opt/oracle/instantclient; \
    export DIR=$(find . -maxdepth 1 -type d -name "instantclient_*" | head -n 1); \
    ln -s "$DIR" /opt/oracle/instantclient/current; \
    echo "/opt/oracle/instantclient/current" > /etc/ld.so.conf.d/oracle-instantclient.conf; \
    ldconfig; \
    docker-php-ext-configure pdo_oci --with-pdo-oci=instantclient,/opt/oracle/instantclient/current,19.28; \
    wget https://pecl.php.net/get/oci8-2.2.0.tgz; \
    tar -xzf oci8-2.2.0.tgz; \
    cd oci8-2.2.0; \
    phpize; \
    ./configure --with-oci8=instantclient,/opt/oracle/instantclient/current; \
    make -j"$(nproc)"; \
    make install; \
    docker-php-ext-install pdo_oci; \
    docker-php-ext-enable oci8

# --- Otras extensiones PHP necesarias para Symfony ---
RUN docker-php-ext-install pdo mbstring xml zip opcache


WORKDIR /var/www/symfony
COPY . /var/www/symfony
RUN chown -R www-data:www-data /var/www/symfony

EXPOSE 9000
CMD ["php-fpm"]
