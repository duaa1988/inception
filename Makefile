# =============================================================
# Makefile for 42 Inception Project
# Provides convenient commands to manage Docker services
# =============================================================

# -------------------------------------------------------------
# Build and start everything
# -------------------------------------------------------------
all: build up
# 'all' will build the images and start containers

# -------------------------------------------------------------
# Create persistent data directories
# -------------------------------------------------------------
create_volumes:
	@mkdir -p /home/${USER}/data/mariadb
	@mkdir -p /home/${USER}/data/wordpress

# -------------------------------------------------------------
# Build Docker images
# -------------------------------------------------------------
build: create_volumes
	@cd srcs && docker compose build
# Depends on 'create_volumes' to ensure directories exist

# -------------------------------------------------------------
# Start containers in detached mode
# -------------------------------------------------------------
up:
	@cd srcs && docker compose up -d

# -------------------------------------------------------------
# Stop containers
# -------------------------------------------------------------
down:
	@cd srcs && docker compose down

# -------------------------------------------------------------
# Full cleanup: containers, volumes, networks, and host data
# -------------------------------------------------------------
fclean:
	@cd srcs && docker compose down -v
	@yes | docker system prune -af
	@yes | docker volume prune -f
	@yes | docker network prune -f
	@sudo rm -rf /home/${USER}/data/mariadb
	@sudo rm -rf /home/${USER}/data/wordpress

# -------------------------------------------------------------
# Alias to stop containers only
# -------------------------------------------------------------
clean: down

# -------------------------------------------------------------
# Rebuild everything
# -------------------------------------------------------------
re: clean all

# -------------------------------------------------------------
# Restart containers without rebuilding
# -------------------------------------------------------------
restart:
	@cd srcs && docker compose restart

# -------------------------------------------------------------
# Prevent Make from treating these as filenames
# -------------------------------------------------------------
.PHONY: all create_volumes build up down fclean clean re restart