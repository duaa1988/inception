# =============================================================
# Dockerfile for WordPress PHP-FPM container
# Alpine-based for 42 Inception project
# =============================================================

# -------------------------------------------------------------
# Base image
# -------------------------------------------------------------
# Use lightweight Alpine Linux for a small container size
FROM alpine:3.22

# -------------------------------------------------------------
# Install required packages
# -------------------------------------------------------------
# - php, php83-fpm → PHP and PHP-FPM to run WordPress
# - php83-mysqli, php83-mbstring, php83-gd, php83-opcache, php83-phar, php83-xml
#   → PHP extensions required by WordPress
# - mariadb-client → CLI client to test database connections
# - wget, tar → Tools used by WP-CLI or for downloads
RUN apk update && apk add php php83 php83-fpm php83-mysqli php83-mbstring php83-gd php83-opcache php83-phar php83-xml mariadb-client wget tar

# -------------------------------------------------------------
# Copy entrypoint script
# -------------------------------------------------------------
# This script handles WordPress download, configuration, and PHP-FPM startup
COPY tools/entrypoint.sh /entrypoint.sh

# -------------------------------------------------------------
# Copy WP-CLI
# -------------------------------------------------------------
# WP-CLI allows command-line management of WordPress
COPY tools/wp-cli.phar /usr/local/bin/wp

# Make WP-CLI executable
RUN chmod +x /usr/local/bin/wp

# -------------------------------------------------------------
# Copy PHP-FPM pool configuration
# -------------------------------------------------------------
# Configure PHP-FPM to listen for FastCGI requests
COPY conf/www.conf /etc/php83/php-fpm.d/www.conf

# Make the entrypoint script executable
RUN chmod +x /entrypoint.sh

# -------------------------------------------------------------
# Set entrypoint
# -------------------------------------------------------------
# Runs the script when container starts
ENTRYPOINT ["/entrypoint.sh"]