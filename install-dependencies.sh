#!/bin/bash

# Install build dependencies for dyff Debian package
# Run this script on a Debian/Ubuntu system before building

set -e

echo "Installing build dependencies for dyff Debian package..."

# Update package list
sudo apt-get update

# Install essential build tools
sudo apt-get install -y \
    devscripts \
    build-essential \
    debhelper \
    dh-golang

# Try to install golang-go, fallback to golang-any if needed
if ! sudo apt-get install -y golang-go; then
    echo "golang-go not available, trying golang-any..."
    sudo apt-get install -y golang-any
fi

echo "Build dependencies installed successfully!"
echo ""
echo "You can now run: ./build-debian-package.sh"
