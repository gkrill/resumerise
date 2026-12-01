#!/usr/bin/env bash
# Verify a single-file HTML app still works after a restyle.
#
#   verify_page.sh <page.html>          run all checks
#   verify_page.sh --list <page.html>   just print the ids/classes the script depends on
#
# Checks, in order of how often they catch a real bug during a redesign:
#   1. every id the script looks up still exists in the markup
#   2. every class used in querySelector/querySelectorAll still appears
#   3. the script still parses
#
# Exit 0 = all green. Exit 1 = something is broken; the output names it.

set -uo pipefail

LIST_ONLY=0
if [ "${1:-}" = "--list" ]; then LIST_ONLY=1; shift; fi
PAGE="${1:-}"
if [ -z "$PAGE" ] || [ ! -f "$PAGE" ]; then
  echo "usage: verify_page.sh [--list] <path-to-page.html>" >&2; exit 2
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
JS="$TMP/app.js"

# Pull every inline <script> block (skip ones with src=, they are not inline code).
awk '
  /<script[^>]*src=/ { next }
  /<script[^>]*>/ { inside=1; sub(/^.*<script[^>]*>/,""); if ($0 != "") print; next }
  /<\/script>/ { if (inside) { sub(/<\/script>.*$/,""); if ($0 != "") print; inside=0 }; next }
  inside { print }
' "$PAGE" > "$JS"

if [ ! -s "$JS" ]; then echo "note: no inline script found in $PAGE — nothing to verify"; exit 0; fi

# --- what the script depends on -------------------------------------------------
# $("name") and getElementById("name")
grep -oE '(\$\(|getElementById\()\s*"[A-Za-z0-9_-]+"' "$JS" \
  | grep -oE '"[A-Za-z0-9_-]+"' | tr -d '"' | sort -u > "$TMP/ids.txt"
# .class inside querySelector / querySelectorAll / closest
grep -oE '(querySelectorAll|querySelector|closest)\(\s*"\.[A-Za-z0-9_-]+' "$JS" \
  | grep -oE '"\.[A-Za-z0-9_-]+' | sed 's/^"\.//' | sort -u > "$TMP/classes.txt"

if [ "$LIST_ONLY" = "1" ]; then
  echo "ids the script looks up ($(wc -l < "$TMP/ids.txt" | tr -d ' ')):"
  sed 's/^/  #/' "$TMP/ids.txt"
  echo "classes used in selectors ($(wc -l < "$TMP/classes.txt" | tr -d ' ')):"
  sed 's/^/  ./' "$TMP/classes.txt"
  exit 0
fi

FAIL=0

# --- 0. ids are unique ---------------------------------------------------------
# Two elements sharing an id is silent: getElementById returns the first in
# document order, so the second element's wiring simply stops working. A
# restyle causes this by giving a new wrapper a name something already had.
DUPES=$(grep -oE 'id="[A-Za-z0-9_-]+"' "$PAGE" | sort | uniq -d | sed 's/id=//;s/"//g')
if [ -n "$DUPES" ]; then
  echo "FAIL  these ids appear more than once in the markup:"
  for d in $DUPES; do echo "        #$d"; done
  echo "      Only the first one is reachable. Rename or remove the duplicate."
  FAIL=1
else
  echo "ok    every id in the markup is unique"
fi

# --- 1. ids still present -------------------------------------------------------
MISSING_IDS=""
while read -r id; do
  [ -z "$id" ] && continue
  if ! grep -qE "id=[\"']${id}[\"']" "$PAGE"; then MISSING_IDS="$MISSING_IDS $id"; fi
done < "$TMP/ids.txt"

if [ -n "$MISSING_IDS" ]; then
  echo "FAIL  ids the script reads but the markup no longer has:"
  for id in $MISSING_IDS; do
    echo "        #$id   used at: $(grep -nE "(\\\$\(|getElementById\()\s*\"$id\"" "$JS" | head -1 | cut -d: -f1 || echo '?')"
  done
  echo "      A redesign usually causes this by tidying away an element that looked"
  echo "      decorative. Put the element back, or keep its id on whatever replaced it."
  FAIL=1
else
  echo "ok    all $(wc -l < "$TMP/ids.txt" | tr -d ' ') ids the script reads are present"
fi

# --- 2. classes still present ---------------------------------------------------
MISSING_CLASSES=""
while read -r c; do
  [ -z "$c" ] && continue
  if ! grep -qE "class=[\"'][^\"']*\b${c}\b" "$PAGE"; then MISSING_CLASSES="$MISSING_CLASSES $c"; fi
done < "$TMP/classes.txt"

if [ -n "$MISSING_CLASSES" ]; then
  echo "WARN  classes used in selectors but not found in the markup:$MISSING_CLASSES"
  echo "      Fine if the script adds them at runtime; a bug if you renamed them."
else
  echo "ok    all $(wc -l < "$TMP/classes.txt" | tr -d ' ') selector classes are present"
fi

# --- 3. the script parses -------------------------------------------------------
ENGINE=""
if command -v node >/dev/null 2>&1; then ENGINE="node"
elif command -v osascript >/dev/null 2>&1; then ENGINE="osascript"
fi

case "$ENGINE" in
  node)
    if ERR=$(node --check "$JS" 2>&1); then
      echo "ok    script parses (node)"
    else
      echo "FAIL  script does not parse — every control on the page will be dead:"
      echo "$ERR" | sed 's/^/        /' | head -8; FAIL=1
    fi
    ;;
  osascript)
    cat > "$TMP/check.scpt" <<'JXA'
ObjC.import("Foundation")
var p = $.NSProcessInfo.processInfo.environment.objectForKey("JSFILE").js
var src = $.NSString.stringWithContentsOfFileEncodingError(p, $.NSUTF8StringEncoding, null).js
try { new Function(src); "OK" } catch (e) { "ERR: " + e.message }
JXA
    RES=$(JSFILE="$JS" osascript -l JavaScript "$TMP/check.scpt" 2>&1)
    if [ "$RES" = "OK" ]; then
      echo "ok    script parses (JavaScriptCore)"
    else
      echo "FAIL  script does not parse — every control on the page will be dead:"
      echo "        ${RES#ERR: }"
      echo "      Find it by bisecting: parse the file up to each top-level function"
      echo "      until one fails. The break is just after the last one that parsed."
      FAIL=1
    fi
    ;;
  *)
    echo "WARN  no JavaScript engine found (node or macOS osascript) — syntax NOT checked"
    echo "      This is the check that catches a dead page. Do not publish blind."
    ;;
esac

echo
if [ "$FAIL" = "0" ]; then echo "PASS  $PAGE"; else echo "BROKEN  $PAGE — fix the FAIL lines above before publishing"; fi
exit $FAIL
