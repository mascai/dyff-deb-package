# Debian Package for dyff

This directory contains the Debian packaging files for `dyff`, a diff tool for YAML files, and sometimes JSON.

## Package Information

- **Package Name**: dyff
- **Version**: 1.10.2-1
- **Section**: utils
- **Priority**: optional
- **License**: MIT
- **Architecture**: any (Go binary)

## Package Structure

The Debian package follows the standard structure with the following files in the `debian/` directory:

### Core Package Files

- `control` - Package metadata, dependencies, and description
- `changelog` - Package version history and changes
- `copyright` - License and copyright information
- `rules` - Build instructions (Makefile)
- `compat` - Debhelper compatibility level (13)
- `install` - File installation paths
- `golang.mk` - Go-specific build configuration
- `dyff.docs` - Documentation files to include

## Building the Package

### Prerequisites

On a Debian/Ubuntu system, install the required build tools:

```bash
sudo apt-get update
sudo apt-get install -y devscripts build-essential debhelper dh-golang golang-go
```

### Build Process

1. **Navigate to the source directory**:
   ```bash
   cd /path/to/dyff-source
   ```

2. **Run the build script**:
   ```bash
   ./build-debian-package.sh
   ```

   Or manually build:
   ```bash
   dpkg-buildpackage -us -uc
   ```

### Generated Files

After a successful build, the following files will be created in the parent directory:

- `dyff_1.10.2-1_amd64.deb` - The binary package
- `dyff_1.10.2-1.dsc` - Source package description
- `dyff_1.10.2-1.tar.xz` - Source package tarball
- `dyff_1.10.2-1_amd64.buildinfo` - Build information
- `dyff_1.10.2-1_amd64.changes` - Package changes log

## Package Contents

The package installs:

- `/usr/bin/dyff` - The main executable
- `/usr/share/doc/dyff/` - Documentation (README.md, LICENSE)
- `/usr/share/doc/dyff/changelog.Debian.gz` - Debian changelog
- `/usr/share/doc/dyff/copyright` - Copyright information

## Installation

To install the package:

```bash
sudo dpkg -i dyff_1.10.2-1_amd64.deb
```

To remove the package:

```bash
sudo dpkg -r dyff
```

## Compliance with Debian Policy

This package follows the Debian Policy Manual:

- ✅ No external patches applied (uses upstream source as-is)
- ✅ Proper package metadata in `control`
- ✅ Standard file locations (`/usr/bin/`, `/usr/share/doc/`)
- ✅ Proper copyright and license information
- ✅ Uses debhelper for consistent build process
- ✅ Follows Go packaging guidelines
- ✅ Includes proper documentation

## Dependencies

### Build Dependencies
- debhelper (>= 13)
- dh-golang
- golang-any (>= 2:1.23~)
- Various Go module dependencies (automatically resolved)

### Runtime Dependencies
- Minimal runtime dependencies (Go binary is statically linked)

## Testing

After installation, test the package:

```bash
# Check if dyff is installed
which dyff

# Test basic functionality
dyff --version

# Test with sample files
echo "key: value1" > test1.yml
echo "key: value2" > test2.yml
dyff between test1.yml test2.yml
```

## Maintenance

To update the package for a new upstream version:

1. Update the version in `debian/changelog`
2. Update the version in `debian/control` if needed
3. Update the source URL and checksums
4. Test the build process
5. Update this documentation

## Notes

- This package uses Go modules and builds the binary statically
- No patches are applied to the upstream source
- The package follows the "native" Go packaging approach
- All Go dependencies are handled through the module system
- The binary is installed to `/usr/bin/dyff` following FHS standards
