#!/bin/bash
apt-get update -y
apt-get install -y docker.io -y
systemctl start docker
systemctl enable docker

export AWS_REGION=us-east-1


docker pull ortalb2025/terraform-app:v1
docker run -d -p 80:80 -e AWS_REGION=$AWS_REGION ortalb2025/terraform-app:v1
