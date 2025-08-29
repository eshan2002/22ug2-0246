# MyApp Docker Web App (Apache + PostgreSQL)

## Deployment Requirements
- Docker
- (Optional) Docker Compose

## Application Description
A 2-service app:
- **Apache (httpd)** web server on port 8080.
- **PostgreSQL** database with persistent volume.

## Network and Volume
- **Network**: myapp-network
- **Volume**: myapp-db (stores PostgreSQL data)

## Container Configuration
- `myapp-web`: Runs Apache, listens on port 8080.
- `myapp-db`: Runs PostgreSQL, persistent storage.

## Instructions

### Prepare
```bash
./prepare-app.sh
```

### Start
```bash
./start-app.sh
```
Access at: [http://localhost:8080](http://localhost:8080)

### Stop
```bash
./stop-app.sh
```

### Remove
```bash
./remove-app.sh
```

## Example Workflow
```bash
./prepare-app.sh
./start-app.sh
# Open http://localhost:8080
./stop-app.sh
./remove-app.sh
```
