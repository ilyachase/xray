#!/bin/bash
set -e

# Ensure config directory exists
mkdir -p /usr/local/etc/xray

# Copy config from git repo to persistent volume (overwrites if exists)
cp /app/config.json /usr/local/etc/xray/config.json

# Start xray
exec xray run -c /usr/local/etc/xray/config.json

