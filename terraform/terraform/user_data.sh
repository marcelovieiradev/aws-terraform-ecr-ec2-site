#!/bin/bash
set -e

dnf update -y
dnf install -y docker aws-cli

systemctl enable docker
systemctl start docker
usermod -aG docker ec2-user

aws ecr get-login-password --region ${aws_region} | docker login --username AWS --password-stdin 585662413697.dkr.ecr.${aws_region}.amazonaws.com

docker pull 585662413697.dkr.ecr.${aws_region}.amazonaws.com/${ecr_repository}:latest || true

docker rm -f site-prod || true

docker run -d \
  --name site-prod \
  -p 80:80 \
  585662413697.dkr.ecr.${aws_region}.amazonaws.com/${ecr_repository}:latest