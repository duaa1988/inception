# User Documentation

Welcome to the Inception project! This guide explains, in clear and simple terms, how to use and administer the provided Docker stack.

---

## 1. Services Provided by the Stack

The stack includes the following services:
- **Nginx**: Acts as a secure web server and reverse proxy, serving the website over HTTPS.
- **WordPress**: Provides a fully functional content management system (CMS) for building and managing your website.
- **MariaDB**: Serves as the database backend for WordPress, storing all site data securely.

All services run in isolated Docker containers for security and reliability.

---

## 2. Starting and Stopping the Project

### Starting the Project
1. Open a terminal and navigate to the project directory.
2. Run:
   ```bash
   make all
   ```
   This command builds the Docker images (if needed), creates required directories, and starts all services.

### Stopping the Project
- To stop and remove all running containers:
  ```bash
  make down
  ```
- To completely clean up containers, volumes, networks, and data:
  ```bash
  make fclean
  ```

---

## 3. Accessing the Website and Administration Panel

- **Website**: Open your browser and go to:
  - `https://dal-odat.42.fr 
- **WordPress Admin Panel**: Visit:
  - `https://dal-odat.42.fr/wp-admin`
  - Log in using the credentials provided in the `secrets/credentials.txt` file.

---

## 4. Locating and Managing Credentials

- All sensitive credentials are stored in the `secrets/` directory:
  - `db_root_password.txt`: MariaDB root password
  - `db_password.txt`: WordPress database user password
  - `credentials.txt`: WordPress admin and user credentials

- To update credentials:
  1. Edit the relevant file in the `secrets/` directory.
  2. Restart the affected services using `make restart` or `make down` followed by `make up`.

---

## 5. Checking Service Status

- To check if all services are running correctly:
  - Run:
    ```bash
    docker-compose -f srcs/docker-compose.yml ps
    ```
    or
    ```bash
    make ps
    ```
  - All services should show a `healthy` or `Up` status.

- For more detailed logs:
  ```bash
  docker-compose -f srcs/docker-compose.yml logs
  ```

- Health checks are built-in; if a service fails, Docker will attempt to restart it automatically.

---

For further details, refer to the README.md or contact the project maintainer.
