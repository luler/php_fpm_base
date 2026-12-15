# 使用官方 PHP 8.5 FPM 镜像（Debian 13 Trixie，跟随 PHP 补丁更新）
FROM php:8.5-fpm-trixie

# 编译工具已随 Debian 版 PHP 官方镜像提供
RUN apt-get update \
    && apt-get install -y --no-install-recommends nginx supervisor \
    && rm -rf /var/lib/apt/lists/*

# PHP 8.5 已内置 OPcache，只需编译 MySQL 扩展
RUN docker-php-ext-install -j"$(nproc)" pdo_mysql mysqli

# 安装支持 PHP 8.5 的 Redis 扩展
RUN pecl install redis-6.3.0 \
    && docker-php-ext-enable redis \
    && rm -rf /tmp/pear

# 使用 Supervisor 启动服务
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/supervisord.conf"]