#!/bin/bash
echo "Preparing app ..."

# Create network
docker network create myapp-network

# Create persistent volume for PostgreSQL
docker volume create myapp-db

# (Optional) Build custom images here if needed
