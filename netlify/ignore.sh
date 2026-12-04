#!/usr/bin/env bash
# Netlify runs this before a build (see "ignore" in netlify.toml):
#   exit 0 = nothing that affects the website changed, skip the build
#   exit 1 = build
# A production deploy costs credits and a skipped one does not, so merges that only
# touch the database, the docs, the tests or the Android / iOS projects do not deploy.
# Netlify compares against CACHED_COMMIT_REF, the last commit it built, so changes
# from skipped merges are still picked up by the next build.

# Nothing to compare with (first build, cleared cache): build.
if [ -z "${CACHED_COMMIT_REF:-}" ] || [ -z "${COMMIT_REF:-}" ] || [ "$CACHED_COMMIT_REF" = "$COMMIT_REF" ]; then
  exit 1
fi
# The earlier commit is not in this checkout: build.
git cat-file -e "$CACHED_COMMIT_REF^{commit}" 2>/dev/null || exit 1

if git diff --quiet "$CACHED_COMMIT_REF" "$COMMIT_REF" -- \
    app netlify netlify.toml \
    ':(exclude)app/android' ':(exclude)app/ios' \
    ':(exclude)app/test' ':(exclude)app/integration_test' \
    ':(exclude)app/tool' ':(exclude)app/*.md' ':(exclude)app/*.ps1'; then
  echo "No change to the website since $CACHED_COMMIT_REF: skipping this build."
  exit 0
fi
exit 1
