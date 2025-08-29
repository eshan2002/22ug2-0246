#!/bin/bash
echo "Stopping app ..."

docker stop myapp-web
docker stop myapp-db

echo "App stopped (data still saved)."
