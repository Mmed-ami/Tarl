@echo off
REM Plateforme TARL - Cleanup Script

echo Cleaning up Plateforme TARL...

REM Stop and remove all containers
echo Stopping and removing containers...
docker-compose down -v --remove-orphans

REM Remove unused volumes
echo Removing unused volumes...
docker volume prune -f

REM Remove unused networks
echo Removing unused networks...
docker network prune -f

REM Remove unused images
echo Removing unused images...
docker image prune -f

echo Cleanup complete!