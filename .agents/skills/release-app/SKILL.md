---
name: release-app
description: Release a new version of AI Interview Simulator (Bump version, Update Release Notes, Run Build & Lint, Commit, Tag, Push)
---

# Release App Skill

When the user asks to release a new version of the app, follow these steps strictly:

## 1. Pre-flight & Build Verification
Verify that TypeScript compilation, bundle build, and lint pass:
```bash
npm run build && npm run lint
```
If any check fails, resolve the issue before proceeding.

## 2. Bump Version
Run the version increment script from the project root:
```bash
.agents/skills/release-app/scripts/up_version.sh [patch|minor|major|version]
```
*(Defaults to `patch` if no argument is passed; for initial release or explicit version pass e.g. `1.0.0`)*.
This updates both `package.json` and `package-lock.json`. Note the new version output by the script.

## 3. Draft Release Notes
Review recent git commits to generate a structured summary of changes:
```bash
git log --oneline -n 30
```
Group changes into clear sections:
- **Features & Architecture**
- **3D Avatar & Voice Synthesis**
- **LLM & Agentic Workflows**
- **UI & Usability**
- **Bug Fixes & Maintenance**

## 4. Update `RELEASE_NOTES.md`
Update `RELEASE_NOTES.md` in the project root by prepending a new section right below the `# Release Notes` heading:
```markdown
## vX.Y.Z
**Release Date:** Month Day, Year

### Features & Improvements
- Description of feature 1
- Description of feature 2

### Bug Fixes
- Description of bug fix
```

## 5. Publish Release
Run the automated release script from the project root:
```bash
.agents/skills/release-app/scripts/release_app.sh
```
This script will:
1. Verify build and lint checks pass.
2. Commit all updated files with `Release vX.Y.Z`.
3. Extract the release notes for `## vX.Y.Z` from `RELEASE_NOTES.md`.
4. Create an annotated git tag: `git tag -a vX.Y.Z -m "Release vX.Y.Z" -m "<release-notes>"`.
5. Push both the branch commit and the annotated tag to the remote repository (`origin`).
