# Secure Crypto Platform ECS

A Terraform-managed infrastructure project for deploying a secure crypto platform application. This project uses AWS ECS for container orchestration and GitLab for version control integration.

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- [Python](https://www.python.org/downloads/) >= 3.8
- AWS CLI configured with appropriate permissions.

## Setup

1.  **Environment Variables**:
    Before running the Python scripts or Terraform, ensure you have set the necessary environment variables to avoid hardcoding secrets.

    For the Python scripts:
    ```bash
    export AWS_RDS_URL="your-db-host"
    export AWS_RDS_USERNAME="your-db-user"
    export AWS_RDS_PASSWORD="your-db-password"
    export AWS_RDS_DB_NAME="your-db-name"
    ```

    For Terraform:
    ```bash
    export TF_VAR_gitlab_token="your-gitlab-token"
    # If using specific lab session IDs
    export TF_VAR_session_id="your-session-id"
    ```

2.  **Database Initialization**:
    Run the Python scripts to initialize your database tables (ensure your DB is reachable):
    ```bash
    python crypto_app_db_script.py
    python login_app_db_script.py
    ```

## Usage

Initialize and apply the Terraform configuration:

```bash
terraform init
terraform plan
terraform apply
```
