# DevOps Cloud Dashboard

A simple Flask web app to view AWS infrastructure created for this project.

## Features
- List EC2 instances in the Auto Scaling Group
- Show subnets in the project VPC
- Display Application Load Balancer (ALB) status

## Prerequisites
- Python 3.9+
- AWS credentials with access to EC2, ASG, and ELB
- Flask and Boto3 installed

## Deploy Infrastructure

Before running the Flask app, you need to create the AWS resources using Terraform.

1. Navigate to the Terraform folder (if your Terraform files are in a separate directory):
   ```bash
   cd terraform
   terraform init
   terraform plan
   terraform apply

   Terraform will ask for confirmation. Type yes to proceed.




## Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/OrtalBashari/terra-form-Flask.git
   cd terra-form-Flask
   python -m venv venv

   Create a virtual environment:
   python -m venv venv
   source venv/bin/activate  # Linux/Mac
   venv\Scripts\activate     # Windows
   pip install -r requirements.txt
   python app.py




