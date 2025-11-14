#!/bin/bash
apt-get update -y
apt-get install -y docker.io docker-compose git
usermod -aG docker ubuntu
mkdir -p /home/ubuntu/docker
chown ubuntu:ubuntu /home/ubuntu/docker
