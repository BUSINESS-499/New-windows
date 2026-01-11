#!/bin/bash
# Create the storage folder if it doesn't exist
mkdir -p /workspaces/windows-storage

# Run the Windows container with optimized space settings
sudo docker run -it --rm \
    --device=/dev/kvm \
    --cap-add NET_ADMIN \
    -e DISK_SIZE=40G \
    -e RAM_SIZE=8G \
    -p 8006:8006 \
    -p 3389:3389 \
    -v /workspaces/windows-storage:/storage \
    dockurr/windows
