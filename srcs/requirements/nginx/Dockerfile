# =============================================================
# Dockerfile for Nginx with Self-Signed SSL
# Docker / 42 Inception Setup
# =============================================================

# -------------------------------------------------------------
# Base image
# -------------------------------------------------------------
# Use lightweight Alpine Linux for a small container size
FROM alpine:3.22

# -------------------------------------------------------------
# Install required packages
# -------------------------------------------------------------
# - nginx → web server
# - openssl → create self-signed SSL certificates
RUN apk update && apk add nginx openssl

# -------------------------------------------------------------
# Copy configuration file
# -------------------------------------------------------------
# Replace default Nginx config with our custom configuration
COPY conf/nginx.conf /etc/nginx/nginx.conf

# -------------------------------------------------------------
# Copy entrypoint script
# -------------------------------------------------------------
# This script generates SSL certificates if missing and starts Nginx
COPY tools/entrypoint.sh /entrypoint.sh

# Make the entrypoint script executable
RUN chmod +x /entrypoint.sh

# -------------------------------------------------------------
# Set the container command
# -------------------------------------------------------------
# When the container starts, this script will run automatically
CMD [ "/entrypoint.sh" ]