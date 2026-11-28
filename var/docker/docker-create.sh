#!/usr/bin/env bash

docker kill postiz || true 
docker rm postiz || true 
docker create --name postiz -p 4007:5000 --env-file .env.docker localhost/postiz
