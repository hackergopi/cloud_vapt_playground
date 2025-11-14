#!/bin/bash
set -e
# 1. terraform init & apply
cd terraform
terraform init
terraform apply -auto-approve -var "admin_cidr=${ADMIN_CIDR}"
INSTANCE_IP=$(terraform output -raw instance_ip)
cd ..

# 2. copy docker-compose to instance
scp -i ${SSH_KEY_PATH} docker/docker-compose.yml ubuntu@${INSTANCE_IP}:/home/ubuntu/docker/

# 3. ssh and start docker-compose
ssh -i ${SSH_KEY_PATH} ubuntu@${INSTANCE_IP} "cd /home/ubuntu/docker && docker-compose up -d"

echo "Deployed. Access apps at http://${INSTANCE_IP}:3000 and http://${INSTANCE_IP}:80"
