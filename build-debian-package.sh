#!/bin/bash

# Build script for dyff Debian package
# This script should be run on a Debian/Ubuntu system with the necessary tools installed

set -e

echo "Building Debian package for dyff..."

# Check if we're in the right directory
if [ ! -f "go.mod" ] || [ ! -d "debian" ]; then
    echo "Error: Please run this script from the dyff source directory"
    exit 1
fi

# Install build dependencies (uncomment if needed)
# sudo apt-get update
# sudo apt-get install -y devscripts build-essential debhelper dh-golang golang-go

# Clean any previous builds
echo "Cleaning previous builds..."
rm -rf debian/dyff debian/.debhelper debian/files debian/*.debhelper debian/*.substvars
rm -f ../dyff_*.deb ../dyff_*.dsc ../dyff_*.tar.* ../dyff_*.buildinfo ../dyff_*.changes

# Build the package
echo "Building Debian package..."
dpkg-buildpackage -us -uc

echo "Package build completed successfully!"
echo "Generated files:"
ls -la ../dyff_*.* 2>/dev/null || echo "No package files found in parent directory"
