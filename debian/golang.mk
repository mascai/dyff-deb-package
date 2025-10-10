# Go package build configuration

# The Go package name (import path)
GO_PACKAGE := github.com/homeport/dyff

# The main package directory
GO_MAIN_DIR := cmd/dyff

# Build tags (if any)
GO_BUILDTAGS :=

# Test packages (if any)
GO_TEST_PACKAGES := ./...

# Additional Go build flags
GO_BUILD_FLAGS := -v -x

# Override the default build directory
GO_BUILD_DIR := .

# Enable Go module mode
GO_MOD_MODE := on
