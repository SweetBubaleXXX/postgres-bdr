#!/bin/bash

docker compose exec -t primary /post-init.sh
docker compose exec -t secondary /post-init.sh
docker compose exec -it primary /setup-replication.sh
docker compose exec -it secondary /setup-replication.sh
