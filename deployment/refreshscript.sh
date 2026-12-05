#!/bin/bash
docker stop button-site 
docker rm button-site 
docker pull armedpotato/button-site:latest
docker run -d --restart unless-stopped --name button-site -p 80:80 armedpotato/button-site:latest
