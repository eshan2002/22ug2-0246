#!/bin/bash
echo "Removing app ..."

docker rm -f myapp-web myapp-db
docker volume rm myapp-db
docker network rm myapp-network

echo "App completely removed."
