#!/bin/sh
# =============================================================
# MariaDB Initialization Script (OpenRC / Docker Setup)
# =============================================================

# Initialize OpenRC to manage services
openrc

# Prepare directory for MariaDB runtime files
# /run/mysqld is where MariaDB stores temporary files like PID
mkdir -p /run/mysqld
chown mysql:mysql /run/mysqld


# =============================================================
# First-Time Database Setup
# =============================================================

# Check if the MariaDB data directory is empty
# If it is, this is the first time the container is starting
if [ ! -d "${MARIADB_DATABASE_DIR}/mysql" ]; then
    # Setup MariaDB system tables and initial configuration
    rc-service mariadb setup

    # Start MariaDB service temporarily to create databases and users
    rc-service mariadb start

    # Read passwords from Docker secrets
    DB_PASSWORD=$(cat /run/secrets/DB_PASSWORD)
    DB_ROOT_PASSWORD=$(cat /run/secrets/DB_ROOT_PASSWORD)

    # Create database and users, set root password
    # This runs SQL commands directly on the server
    mysql -u root <<EOF
CREATE DATABASE IF NOT EXISTS $DB_NAME;
CREATE USER IF NOT EXISTS '$DB_USER'@'%' IDENTIFIED BY '$DB_PASSWORD';
CREATE USER IF NOT EXISTS '$DB_USER'@'localhost' IDENTIFIED BY '$DB_PASSWORD';
GRANT ALL PRIVILEGES ON $DB_NAME.* TO '$DB_USER'@'%';
GRANT ALL PRIVILEGES ON $DB_NAME.* TO '$DB_USER'@'localhost';
ALTER USER 'root'@'localhost' IDENTIFIED BY '$DB_ROOT_PASSWORD';
ALTER USER 'root'@'%' IDENTIFIED BY '$DB_ROOT_PASSWORD';
FLUSH PRIVILEGES;
EOF

    # Stop MariaDB after initial setup
    mysqladmin -u root shutdown
fi


# =============================================================
# Start MariaDB Daemon
# =============================================================

# Start the MariaDB server in the foreground
# This allows the container to keep running
exec /usr/bin/mariadbd \
    --user=$MARIADB_USER \
    --datadir=$MARIADB_DATABASE_DIR \
    --plugin-dir=$MARIADB_PLUGIN_DIR \
    --pid-file=$MARIADB_PID_FILE