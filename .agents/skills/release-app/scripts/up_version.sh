#!/bin/bash

# up_version.sh
# Bumps semantic version in package.json and package-lock.json
# Usage: ./up_version.sh [patch|minor|major|<specific-version>] (defaults to patch)

set -e

BUMP_TARGET="${1:-patch}"

if [ ! -f "package.json" ]; then
    echo "Error: package.json not found in $(pwd)"
    exit 1
fi

CURRENT_VERSION=$(node -p "require('./package.json').version")

if [ -z "$CURRENT_VERSION" ]; then
    echo "Error: Could not read version from package.json"
    exit 1
fi

if [ "$CURRENT_VERSION" = "0.0.0" ] && [ "$BUMP_TARGET" = "patch" ]; then
    NEW_VERSION="1.0.0"
    npm version "$NEW_VERSION" --no-git-tag-version
else
    NEW_VERSION=$(npm version "$BUMP_TARGET" --no-git-tag-version | sed 's/^v//')
fi

echo "Bumped version from $CURRENT_VERSION to $NEW_VERSION"
