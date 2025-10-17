# Oracle Docker Environments

This project provides a collection of pre-configured, Dockerized Oracle Database learning environments. It simplifies the setup of self-contained Oracle databases with sample data and scripts, making it easy for beginners and intermediate users to learn and practice Oracle Database features.

## Project Structure

- **`docker-compose.yml`**: The main Docker Compose file for orchestrating the database services.
- **`environments/`**: Defines the different learning environments.
  - **`basic/`**: A simple environment for beginners.
    - **`scripts/`**: Initialization and data seeding scripts for the basic environment.
- **`scripts/`**: Automation and utility scripts.
  - **`setup.sh`**: A script to build and start the Docker environment.
- **`docs/`**: Contains documentation, diagrams, and guides.

## Quick Start

### Prerequisites

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)

### Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/oracle-docker-environments.git
   cd oracle-docker-environments
   ```

2. **Run the setup script:**
   ```bash
   ./scripts/setup.sh
   ```
   This will pull the pre-built Oracle 21c image from Docker Hub and start the container in the background.

3. **Verify the setup:**
   The database can take a few minutes to initialize. To check the status, view the container's logs:
   ```bash
   docker compose logs -f oracle-21c
   ```
   Look for the message `DATABASE IS READY TO USE!`.

### Connecting to the Database

- **Service Name**: `ORCLPDB1`
- **Host**: `localhost`
- **Port**: `1521`
- **SYS User Password**: `mysecurepassword` (as defined in `docker-compose.yml`)
- **Basic User**: `basic_user`
- **Basic User Password**: `mypassword` (as defined in `environments/basic/scripts/init.sql`)

You can connect to the database using any SQL client, such as SQL Developer.

## Basic Environment

The `basic` environment is designed for users new to Oracle. It includes:

- A sample user `basic_user`.
- A sample `employees` table with some data.

You can find the initialization and data seeding scripts in the `environments/basic/scripts` directory.