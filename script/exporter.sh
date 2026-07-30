#!/bin/bash

# Download Node Exporter
wget https://github.com/prometheus/node_exporter/releases/download/v1.8.1/node_exporter-1.8.1.linux-amd64.tar.gz

# Extract the tar file
tar -xvf node_exporter-1.8.1.linux-amd64.tar.gz

# Go to extracted folder
cd node_exporter-1.8.1.linux-amd64

# Start Node Exporter
./node_exporter