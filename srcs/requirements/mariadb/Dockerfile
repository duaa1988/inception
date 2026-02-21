# =============================================================
# Dockerfile for MariaDB (Alpine-based) - 42 Inception Setup
# =============================================================

# -------------------------------------------------------------
# Base image
# -------------------------------------------------------------
# Use a small, lightweight Alpine Linux image
FROM alpine:3.22

# -------------------------------------------------------------
# Install required packages
# -------------------------------------------------------------
# - mariadb       → MariaDB server
# - mariadb-client → MariaDB client (for commands like mysql)
# - openrc        → Service manager for starting MariaDB
RUN apk update && apk add --no-cache mariadb mariadb-client openrc

# -------------------------------------------------------------
# Prepare OpenRC
# -------------------------------------------------------------
# Create the directory and file OpenRC needs to run properly
RUN mkdir -p /run/openrc && touch /run/openrc/softlevel

# -------------------------------------------------------------
# Copy MariaDB configuration
# -------------------------------------------------------------
# Copy the custom MariaDB config into the container
COPY conf/mariadb-server.cnf /etc/my.cnf.d/mariadb-server.cnf

# -------------------------------------------------------------
# Copy entrypoint script
# -------------------------------------------------------------
# The script handles database initialization at container start
COPY tools/entrypoint.sh /entrypoint.sh

# Make the entrypoint script executable
RUN chmod +x /entrypoint.sh

# -------------------------------------------------------------
# Set the entrypoint
# -------------------------------------------------------------
# When the container starts, this script will run automatically
ENTRYPOINT [ "/entrypoint.sh" ]