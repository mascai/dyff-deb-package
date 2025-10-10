#!/bin/bash

# Validation script for dyff Debian package structure
# This script checks if all required Debian packaging files are present and valid

set -e

echo "Validating Debian package structure for dyff..."

# Check if we're in the right directory
if [ ! -f "go.mod" ] || [ ! -d "debian" ]; then
    echo "Error: Please run this script from the dyff source directory"
    exit 1
fi

# Required files
REQUIRED_FILES=(
    "debian/control"
    "debian/changelog"
    "debian/copyright"
    "debian/rules"
    "debian/compat"
    "debian/install"
)

# Check if all required files exist
echo "Checking required files..."
for file in "${REQUIRED_FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "✓ $file exists"
    else
        echo "✗ $file missing"
        exit 1
    fi
done

# Check file permissions
echo "Checking file permissions..."
if [ -x "debian/rules" ]; then
    echo "✓ debian/rules is executable"
else
    echo "✗ debian/rules is not executable"
    exit 1
fi

# Check control file format
echo "Checking debian/control format..."
if grep -q "Source: dyff" debian/control; then
    echo "✓ Source package name is correct"
else
    echo "✗ Source package name is incorrect"
    exit 1
fi

if grep -q "Package: dyff" debian/control; then
    echo "✓ Binary package name is correct"
else
    echo "✗ Binary package name is incorrect"
    exit 1
fi

# Check changelog format
echo "Checking debian/changelog format..."
if head -1 debian/changelog | grep -q "dyff (1.10.2-1)"; then
    echo "✓ Changelog version is correct"
else
    echo "✗ Changelog version is incorrect"
    exit 1
fi

# Check copyright file
echo "Checking debian/copyright..."
if grep -q "Format:" debian/copyright && grep -q "MIT" debian/copyright; then
    echo "✓ Copyright file format is correct"
else
    echo "✗ Copyright file format is incorrect"
    exit 1
fi

# Check Go source files
echo "Checking Go source files..."
if [ -f "cmd/dyff/main.go" ]; then
    echo "✓ Main Go source file exists"
else
    echo "✗ Main Go source file missing"
    exit 1
fi

if [ -f "go.mod" ]; then
    echo "✓ Go module file exists"
else
    echo "✗ Go module file missing"
    exit 1
fi

# Check install file
echo "Checking debian/install..."
if grep -q "cmd/dyff/usr/bin/dyff" debian/install; then
    echo "✓ Install file specifies correct binary path"
else
    echo "✗ Install file has incorrect binary path"
    exit 1
fi

echo ""
echo "✓ All validations passed! The package structure is correct."
echo ""
echo "To build the package on a Debian/Ubuntu system:"
echo "  ./build-debian-package.sh"
echo ""
echo "Or manually:"
echo "  dpkg-buildpackage -us -uc"
