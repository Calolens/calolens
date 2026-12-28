#!/usr/bin/env bash
# Says which checks a change needs, from the files it touches:
#   checks=  the food database builder and the pictures
#   tests=   the tests of the app and its packages
#   build=   the Android build
# Every file counts for everything, except where a line below says that it
# cannot matter. So a new folder is checked until someone decides otherwise.
#
#   changes.sh all          everything is needed
#   changes.sh FROM TO      the files that differ between two commits
#   changes.sh - < FILES    a list of files, to try the rules
set -euo pipefail

# Texts for people. Not every .md file: the ones in prompts/ are part of the app.
documents='^(docs/|[^/]+\.md$|LICENSE$|\.gitignore$)'
# release.yml tries itself out when it changes. The website has its own check, site.yml.
none="$documents|^\.github/workflows/(release|site)\.yml$|^site/"
# Tools that nothing in the app or its tests reads. One of their files is shared.
no_tests="$none|^tools/"
shared='^tools/food_db_builder/tests/text_cases\.json$'
# What never ends up in the app.
no_build="$none|^tools/|^pictures/|^app/test/|^packages/[^/]+/test/"

if [ "$1" = all ]; then
  checks=true tests=true build=true
else
  if [ "$1" = - ]; then
    files=$(cat)
  else
    # Without --no-renames, a file moved out of the app shows only its new place.
    files=$(git diff --no-renames --name-only "$1" "$2")
  fi
  other_than() { if grep -qvE "$1" <<< "$files"; then echo true; else echo false; fi; }
  checks=$(other_than "$none")
  tests=$(other_than "$no_tests")
  build=$(other_than "$no_build")
  if grep -qE "$shared" <<< "$files"; then tests=true; fi
fi
printf 'checks=%s\ntests=%s\nbuild=%s\n' "$checks" "$tests" "$build"
