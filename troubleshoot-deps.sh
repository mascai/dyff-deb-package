#!/bin/bash

# Troubleshooting script for Debian package dependencies
# This script helps diagnose dependency issues

set -e

echo "Troubleshooting Debian package dependencies..."
echo "============================================="

# Check available Go packages
echo "Available Go packages:"
apt-cache search golang | grep -E "^golang-" | head -10
echo ""

# Check if golang-go is available
echo "Checking golang-go package:"
if apt-cache show golang-go >/dev/null 2>&1; then
    echo "✓ golang-go is available"
    apt-cache policy golang-go
else
    echo "✗ golang-go is not available"
fi
echo ""

# Check if golang-any is available
echo "Checking golang-any package:"
if apt-cache show golang-any >/dev/null 2>&1; then
    echo "✓ golang-any is available"
    apt-cache policy golang-any
else
    echo "✗ golang-any is not available"
fi
echo ""

# Check current Go installation
echo "Current Go installation:"
if command -v go >/dev/null 2>&1; then
    echo "✓ Go is installed: $(go version)"
else
    echo "✗ Go is not installed"
fi
echo ""

# Check dpkg-buildpackage dependencies
echo "Checking build dependencies with dpkg-checkbuilddeps:"
if command -v dpkg-checkbuilddeps >/dev/null 2>&1; then
    echo "Running dpkg-checkbuilddeps..."
    dpkg-checkbuilddeps 2>&1 || true
else
    echo "dpkg-checkbuilddeps not available"
fi
echo ""

# Show current control file build dependencies
echo "Current build dependencies in debian/control:"
grep -A 10 "Build-Depends:" debian/control || echo "No Build-Depends found"
echo ""

echo "Recommendations:"
echo "1. Try: sudo apt-get update && sudo apt-get install golang-go"
echo "2. If golang-go is not available, try: sudo apt-get install golang-any"
echo "3. Make sure you have the latest package lists: sudo apt-get update"
