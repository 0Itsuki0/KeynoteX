#!/usr/bin/env bash
# Downloads the Keynote Interchange Format JSON schemas and generates Swift types with quicktype.
set -euo pipefail

SCHEMA_URL="https://developer.apple.com/download/files/keynote-interchange-format-json-schema.zip"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
OUT_DIR="$SCRIPT_DIR/../Sources/KeynoteX/GeneratedTypes"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Downloading schemas..."
curl -fsSL "$SCHEMA_URL" -o "$TMP_DIR/schemas.zip"
unzip -q "$TMP_DIR/schemas.zip" -d "$TMP_DIR/unzipped"

# The zip may contain a top-level folder; locate the schema files wherever they are.
SCHEMA_FILES=()
while IFS= read -r -d '' f; do SCHEMA_FILES+=("$f"); done \
  < <(find "$TMP_DIR/unzipped" -name '*.schema.json' -not -path '*/__MACOSX/*' -print0)
[ ${#SCHEMA_FILES[@]} -gt 0 ] || { echo "No *.schema.json found in zip" >&2; exit 1; }
echo "Found ${#SCHEMA_FILES[@]} schema files."

# Schemas $ref each other by file name, so quicktype runs from their directory.
SCHEMA_DIR="$(dirname "${SCHEMA_FILES[0]}")"
GEN_DIR="$TMP_DIR/generated"
mkdir -p "$GEN_DIR"

echo "Running quicktype..."
(cd "$SCHEMA_DIR" && npx --yes quicktype \
  --src-lang schema \
  --lang swift \
  --access-level public \
  --protocol hashable \
  --sendable \
  --multi-file-output \
  --mutable-properties \
  -o "$GEN_DIR/Types.swift" \
  *.schema.json)

# Post-process: explicit Equatable. (quicktype already makes inits public with --access-level public.)
# No `nonisolated`: Swift rejects property wrappers (@Indirect, below) inside nonisolated types.
for f in "$GEN_DIR"/*.swift; do
  sed -i '' -E '/^public (struct|enum|class|final class) /s/Hashable/Hashable, Equatable/' "$f"
  # Drop quicktype's leading header comment (Swift has no --no-leading-comments option). Keeps /// docs.
  perl -0pi -e 's{\A(?://(?!/).*\n)+\n?}{}' "$f"
done

# Replace quicktype's non-Sendable JSONAny class with JSONValue (Sources/KeynoteX/JSONValue.swift).
for f in "$GEN_DIR"/*.swift; do
  [ "$(basename "$f")" = "JSONSchemaSupport.swift" ] && continue
  sed -i '' 's/JSONAny/JSONValue/g' "$f"
done

# JSONSchemaSupport.swift: keep only newJSONDecoder()/newJSONEncoder(); drop JSONNull, JSONCodingKey, JSONAny
# (unused now that JSONAny is replaced with JSONValue).
SUPPORT_FILE="$GEN_DIR/JSONSchemaSupport.swift"
if [ -f "$SUPPORT_FILE" ]; then
  grep -q '^// MARK: - Encode/decode helpers' "$SUPPORT_FILE" \
    || { echo "JSONSchemaSupport.swift layout changed: marker not found" >&2; exit 1; }
  awk '/^\/\/ MARK: - Encode\/decode helpers/ { exit } { print }' "$SUPPORT_FILE" > "$SUPPORT_FILE.tmp"
  mv "$SUPPORT_FILE.tmp" "$SUPPORT_FILE"
fi

# quicktype emits a class (instead of a struct) for self-referencing types. Turn each into a struct;
# the @Indirect step below breaks the recursion.
for f in "$GEN_DIR"/*.swift; do
  [ "$(basename "$f")" = "JSONSchemaSupport.swift" ] && continue
  name="$(sed -n -E 's/^public class ([A-Za-z0-9_]+).*/\1/p' "$f" | head -1)"
  [ -n "$name" ] || continue
  sed -i '' -E \
    -e "s/^public class $name:/public struct $name:/" \
    -e 's/^([[:space:]]+)convenience init/\1init/' \
    "$f"
  # quicktype leaves Sendable off a class with var properties; the struct gets it back.
  grep -q "^public struct $name:.*Sendable" "$f" \
    || sed -i '' -E "s/^(public struct $name:.*) \{$/\1, Sendable {/" "$f"
done

# Store every property whose type is a generated struct out of line with @Indirect
# (Sources/KeynoteX/Indirect.swift). Stored inline, nested structs made single values ~1 MB,
# which made the compiler emit hundreds of MB of copy code (minutes-long builds).
STRUCT_NAMES="$(sed -n -E 's/^public struct ([A-Za-z0-9_]+).*/\1/p' "$GEN_DIR"/*.swift | sort -u | tr '\n' ' ')"
STRUCT_NAMES="$STRUCT_NAMES" perl -pi -e '
  BEGIN { %s = map { $_ => 1 } split " ", $ENV{STRUCT_NAMES} }
  s/^    (public var [A-Za-z0-9_`]+: (\w+)\??)$/exists $s{$2} ? "    \@Indirect $1" : $&/e
' "$GEN_DIR"/*.swift

# Type identifiers are fixed per type, so make them immutable.
sed -i '' 's/^    public var typeIdentifier:/    public let typeIdentifier:/' "$GEN_DIR"/*.swift

# Replace previously generated types.
mkdir -p "$OUT_DIR"
rm -f "$OUT_DIR"/*.swift
cp "$GEN_DIR"/*.swift "$OUT_DIR"/
echo "Wrote $(ls "$GEN_DIR"/*.swift | wc -l | tr -d ' ') files to $OUT_DIR"
