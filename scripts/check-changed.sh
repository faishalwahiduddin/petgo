#!/usr/bin/env bash
# check-changed.sh — analyze & test only changed Dart files in a Flutter repo.
#
# SSOT: ~/ops/system/tools/check-kit/payload/scripts/check-changed.sh (synced byte-identical).
#
#   ./scripts/check-changed.sh                   uncommitted changes (new files too); clean = last commit
#   ./scripts/check-changed.sh --base origin/main  everything since merge-base with ref
#   ./scripts/check-changed.sh --staged          only staged changes
#   ./scripts/check-changed.sh lib/a.dart        only these paths
set -euo pipefail

mode="work"
base=""
paths=()

while [ $# -gt 0 ]; do
  case "$1" in
    --staged) mode="staged"; shift ;;
    --base) base="${2:-}"; mode="base"; shift 2 ;;
    --) shift; paths+=("$@"); break ;;
    *) paths+=("$1"); shift ;;
  esac
done

raw_files=""
if [ ${#paths[@]} -gt 0 ]; then
  raw_files="$(git ls-files --cached --others --exclude-standard -- "${paths[@]}")"
elif [ "$mode" = "staged" ]; then
  raw_files="$(git diff --name-only --relative --diff-filter=ACMR --cached)"
elif [ "$mode" = "base" ]; then
  if [ -z "$base" ]; then
    echo "check: --base requires a ref" >&2
    exit 2
  fi
  mb="$(git merge-base "$base" HEAD)"
  raw_files="$(git diff --name-only --relative --diff-filter=ACMR "$mb"; git ls-files --others --exclude-standard)"
else
  raw_files="$(git diff --name-only --relative --diff-filter=ACMR HEAD; git ls-files --others --exclude-standard)"
  if [ -z "$raw_files" ]; then
    echo "check: working tree is clean, checking the last commit"
    raw_files="$(git diff --name-only --relative --diff-filter=ACMR HEAD~1 HEAD 2>/dev/null || true)"
  fi
fi

dart_files=()
config_changed=""
while IFS= read -r f; do
  [ -z "$f" ] && continue
  [ -f "$f" ] || continue
  case "$f" in
    pubspec.yaml|analysis_options.yaml) config_changed="${config_changed:+$config_changed, }$f" ;;
  esac
  case "$f" in
    *.dart) dart_files+=("$f") ;;
  esac
done <<< "$(printf '%s\n' "$raw_files" | sort -u)"

if [ ${#dart_files[@]} -eq 0 ]; then
  echo "check: nothing changed"
  [ -n "$config_changed" ] && echo "check: config changed ($config_changed); run full flutter analyze && flutter test once before release"
  exit 0
fi

echo "check: ${#dart_files[@]} changed dart file(s)"
flutter analyze "${dart_files[@]}"

# Collect related tests: changed *_test.dart, direct lib/->test/ mirror, and basename match.
test_files=()
add_test() {
  local t="$1"
  [ -f "$t" ] || return 0
  local existing
  for existing in "${test_files[@]+"${test_files[@]}"}"; do
    [ "$existing" = "$t" ] && return 0
  done
  test_files+=("$t")
}

all_tests="$(git ls-files --cached --others --exclude-standard -- 'test/*_test.dart' 'test/**/*_test.dart' 2>/dev/null || true)"

for f in "${dart_files[@]}"; do
  case "$f" in
    *_test.dart)
      add_test "$f"
      ;;
    lib/*.dart)
      rel="${f#lib/}"
      mirror="test/${rel%.dart}_test.dart"
      add_test "$mirror"
      base_name="$(basename "${f%.dart}")_test.dart"
      while IFS= read -r candidate; do
        [ -z "$candidate" ] && continue
        [ "$(basename "$candidate")" = "$base_name" ] && add_test "$candidate"
      done <<< "$all_tests"
      ;;
  esac
done

if [ ${#test_files[@]} -gt 0 ]; then
  echo "check: running ${#test_files[@]} related flutter test file(s)"
  flutter test "${test_files[@]}"
else
  echo "check: no related flutter tests"
fi

if [ -n "$config_changed" ]; then
  echo "check: config changed ($config_changed); run full flutter analyze && flutter test once before release"
fi
