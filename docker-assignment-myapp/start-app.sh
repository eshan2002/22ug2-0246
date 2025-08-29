#!/bin/bash
echo "Starting app ..."

# Start PostgreSQL container
docker run -d   --name myapp-db   --network myapp-network   -e POSTGRES_PASSWORD=pgpass   -e POSTGRES_DB=mydb   -v myapp-db:/var/lib/postgresql/data   --restart unless-stopped   postgres:latest

# Start Apache container
docker run -d   --name myapp-web   --network myapp-network   -p 8080:80   -v $(pwd)/html:/usr/local/apache2/htdocs/   --restart unless-stopped   httpd:latest

echo "The app is available at http://localhost:8080"
