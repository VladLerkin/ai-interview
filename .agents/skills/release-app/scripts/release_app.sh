#!/bin/bash

# release_app.sh
# Automates the release process for AI Interview Simulator:
# 1. Verifies build and lint pass
# 2. Checks current version
# 3. Commits all changes with "Release vX.Y.Z"
# 4. Tags the release with annotated release notes from RELEASE_NOTES.md
# 5. Pushes commit and tag to origin

set -e

NOTES_FILE="RELEASE_NOTES.md"

if [ ! -f "package.json" ]; then
    echo "Error: package.json not found in $(pwd)"
    exit 1
fi

CURRENT_VERSION=$(node -p "require('./package.json').version")

if [ -z "$CURRENT_VERSION" ] || [ "$CURRENT_VERSION" = "0.0.0" ]; then
    echo "Error: Invalid version in package.json ($CURRENT_VERSION). Run up_version.sh first."
    exit 1
fi

TAG_NAME="v$CURRENT_VERSION"
echo "🚀 Preparing release for: $TAG_NAME"

echo "🧪 Verifying build and lint..."
npm run build
npm run lint

# Stage and commit
git add .
git commit -m "Release $TAG_NAME" || echo "Nothing new to commit before tagging"

# Extract release notes for this version from RELEASE_NOTES.md
RELEASE_NOTES=""
if [ -f "$NOTES_FILE" ]; then
    RELEASE_NOTES=$(awk "/^## v$CURRENT_VERSION/ {flag=1; next} /^## v/ {flag=0} flag" "$NOTES_FILE" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')
fi

# Tag release
if [ -n "$RELEASE_NOTES" ]; then
    git tag -a "$TAG_NAME" -m "Release $TAG_NAME" -m "$RELEASE_NOTES"
    echo "🏷️ Committed and created annotated tag: $TAG_NAME with release notes."
else
    git tag "$TAG_NAME"
    echo "🏷️ Committed and tagged: $TAG_NAME (no release notes found in $NOTES_FILE)."
fi

# Push to origin
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)
echo "📤 Pushing branch '$CURRENT_BRANCH' and tag '$TAG_NAME' to origin..."
git push origin "$CURRENT_BRANCH"
git push origin "$TAG_NAME"

echo "🎉 Release $TAG_NAME completed and pushed successfully!"
