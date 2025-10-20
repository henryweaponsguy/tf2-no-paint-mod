#!/bin/bash

CONTAINER_NAME="tf2-no-paint-mod"


echo "Creating the archive..."
docker compose up -d --build

docker exec "$CONTAINER_NAME" bash -c "vpk -x /tfmod/tf2_misc_dir /tfmod/tf/tf2_misc_dir.vpk"

docker exec "$CONTAINER_NAME" bash -c "mkdir -p /tfmod/input/materials/models"
docker exec "$CONTAINER_NAME" bash -c "mv /tfmod/tf2_misc_dir/materials/models/player /tfmod/input/materials/models/player"
docker exec "$CONTAINER_NAME" bash -c "mv /tfmod/tf2_misc_dir/materials/models/workshop /tfmod/input/materials/models/workshop"
docker exec "$CONTAINER_NAME" bash -c "mv /tfmod/tf2_misc_dir/materials/models/workshop_partner /tfmod/input/materials/models/workshop_partner"

# Find items containing paint regions and remove the paint regions
docker exec "$CONTAINER_NAME" bash "/tfmod/remove_paint.sh" "/tfmod/input" "/tfmod/no-paint-mod"

docker exec "$CONTAINER_NAME" bash -c "vpk -c /tfmod/no-paint-mod /tfmod/no-paint-mod.vpk"
echo "Archive created..."

docker exec "$CONTAINER_NAME" bash -c "mv /tfmod/no-paint-mod.vpk /out"
echo "Archive copied outside the container..."

docker compose down
echo "Archive creation complete..."
