# DevOps Cloud Dashboard

A simple Flask web application for visualizing AWS infrastructure deployed with Terraform.

## Features
- View EC2 instances created by the Auto Scaling Group (ASG).
- Display subnets used by the project.
- Check the health and status of the Application Load Balancer (ALB).

## Prerequisites
- Python 3.9+
- AWS credentials with access to:
    - EC2
    - Auto Scaling
    - ALB (Application Load Balancer)
- Installed Python packages:
    - Flask
    - Boto3

## Deploy Infrastructure

Before running the Flask app, you need to create the AWS resources using Terraform.

1. Navigate to the Terraform folder (if your Terraform files are in a separate directory):
   ```bash
   cd terraform
   terraform init
   terraform plan
   terraform apply

   Terraform will ask for confirmation. Type yes to proceed.




## Running the Flask Application
1. Clone the repository:
   ```bash
   git clone https://github.com/OrtalBashari/terra-form-Flask.git
   cd terra-form-Flask

2. Create and activate a virtual environment:   
   python -m venv venv
   source venv/bin/activate  # Linux/Mac
   venv\Scripts\activate     # Windows

3. Install dependencies:
   pip install -r requirements.txt

4. Run the application:   
   python app.py




