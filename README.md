# SQL Server Development Environment

This project contains a complete, containerized SQL Server 2025 environment for local development.

## Prerequisites

1.  Docker Desktop
2.  Azure Data Studio or VS Code (with the `mssql` extension)

## How to Start

1.  **Get the Data:** This project requires the AdventureWorks sample databases. Download the following files and place them in the root of this project:
    * `AdventureWorks2022.bak`
    * `AdventureWorksDW2022.bak`
    * *Download from: [Microsoft SQL Server Samples](https://github.com/Microsoft/sql-server-samples/releases/tag/adventureworks)*

2.  **Start the Container:**
    ```bash
    docker compose up -d
    ```

3.  **Restore the Databases:**
    * Copy the `.bak` files into the running container:
        ```bash
        docker cp AdventureWorks2022.bak {container_name}:/var/opt/mssql/data/
        docker cp AdventureWorksDW2022.bak {container_name}:/var/opt/mssql/data/
        ```
    * Connect to the server (`localhost`, `sa`, `YourStrong@Password123`).
    * Open and run the `scripts/restore_databases.sql` script.