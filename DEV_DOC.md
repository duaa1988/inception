# Developer Documentation

This document provides all the information needed for a developer to set up, build, launch, and manage the Inception project.

---

## 1. Environment Setup from Scratch

### Prerequisites
- Docker and Docker Compose installed
- `make` utility available
- Sufficient disk space for persistent data (default: `/home/$USER/data/`)

### Configuration Files
- `srcs/.env`: Contains environment variables for domain, database, etc.
  - Example:
    ```bash
    DOMAIN_NAME=your-domain.com
    DB_NAME=wordpress
    DB_USER=wordpress_user
    DB_HOST=mariadb
    # ...other variables as needed
    ```

### Secrets
- All sensitive credentials must be placed in the `secrets/` directory:
  - `db_root_password.txt`: MariaDB root password
  - `db_password.txt`: WordPress DB user password
  - `credentials.txt`: WordPress admin/user credentials

---

## 2. Build and Launch the Project

### Using the Makefile
- To build and start all services:
  ```bash
  make all
  ```
- To build images only:
  ```bash
  make build
  ```
- To start services (detached):
  ```bash
  make up
  ```
- To stop and remove containers:
  ```bash
  make down
  ```
- To clean everything (containers, volumes, networks, data):
  ```bash
  make fclean
  ```
- To rebuild from scratch:
  ```bash
  make re
  ```

### Using Docker Compose Directly
- All orchestration is handled by `srcs/docker-compose.yml`.
- Example:
  ```bash
  docker-compose -f srcs/docker-compose.yml up --build
  docker-compose -f srcs/docker-compose.yml down
  ```

---

## 3. Managing Containers and Volumes

- List running containers:
  ```bash
  docker-compose -f srcs/docker-compose.yml ps
  ```
- View logs for all services:
  ```bash
  docker-compose -f srcs/docker-compose.yml logs
  ```
- Restart a specific service:
  ```bash
  docker-compose -f srcs/docker-compose.yml restart <service>
  ```
- List Docker volumes:
  ```bash
  docker volume ls
  ```
- Inspect a volume:
  ```bash
  docker volume inspect <volume_name>
  ```
- Remove unused volumes:
  ```bash
  docker volume prune
  ```

---

## 4. Data Storage and Persistence

- All persistent data is stored on the host at:
  - `/home/$USER/data/mariadb` (MariaDB database files)
  - `/home/$USER/data/wordpress` (WordPress files and uploads)
- These directories are bind-mounted into the containers, ensuring data persists even if containers are removed or recreated.
- To back up data, simply copy the contents of `/home/$USER/data/`.

---

For further details, refer to the README.md or contact the project maintainer.
