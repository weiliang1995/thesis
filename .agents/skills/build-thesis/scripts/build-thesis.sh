#!/bin/sh
# Run from any directory. No Python, package installation, or manuscript edits.
set -eu

script_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
root=$(CDPATH='' cd -- "$script_dir/../../../.." && pwd)
cd "$root"
manifest="$root/thesis-files.txt"
defaults="$root/thesis-docx.yaml"
output="$root/build/thesis-draft.docx"
check_only=false
while [ "$#" -gt 0 ]; do
    case "$1" in
        --check) check_only=true; shift ;;
        --output)
            [ "$#" -ge 2 ] || { echo '--output requires a DOCX path' >&2; exit 2; }
            output=$2; shift 2 ;;
        -h|--help)
            echo 'Usage: sh build-thesis.sh [--check] [--output path.docx]'; exit 0 ;;
        *) echo "Unknown argument: $1" >&2; exit 2 ;;
    esac
done
case "$output" in
    *.docx) ;;
    *) echo 'Output must end in .docx' >&2; exit 2 ;;
esac
[ -f "$manifest" ] && [ -f "$defaults" ] || {
    echo 'Missing thesis-files.txt or thesis-docx.yaml' >&2; exit 1;
}
work_dir=$(mktemp -d "${TMPDIR:-/tmp}/thesis-docx.XXXXXX")
trap 'rm -rf "$work_dir"' 0
trap 'exit 1' HUP INT TERM
awk 'NF && $0 !~ /^#/ { sub(/\r$/, ""); print }' "$manifest" > "$work_dir/sources"
[ -s "$work_dir/sources" ] || { echo 'Manifest contains no sources' >&2; exit 1; }
if ! awk '!seen[$0]++ { next } { print "Duplicate source: " $0; bad=1 } END { exit bad }' "$work_dir/sources"; then
    exit 1
fi
set --
resource_path="$root"
needs_svg=false
needs_mermaid=false
review_notes=0
while IFS= read -r source; do
    case "$source" in
        *'/../'*|../*|*'/./'*|/*) echo "Invalid source path: $source" >&2; exit 1 ;;
        chapters/*.md|front-matter.md|references/references.md) ;;
        *) echo "Outside active manuscript scope: $source" >&2; exit 1 ;;
    esac
    [ -s "$source" ] || { echo "Missing or empty source: $source" >&2; exit 1; }
    set -- "$@" "$source"
    resource_path="$resource_path:$root/$(dirname -- "$source")"
    if grep -Eiq '\.svg([)>"[:space:]]|$)' "$source"; then needs_svg=true; fi
    if grep -Eq '^[[:space:]]*(```|~~~).*mermaid' "$source"; then needs_mermaid=true; fi
    count=$(awk '/REVIEW TODO/ { n++ } END { print n+0 }' "$source")
    review_notes=$((review_notes + count))
done < "$work_dir/sources"
find chapters -type f -name '*.md' -print > "$work_dir/active"
while IFS= read -r source; do
    if ! grep -Fxq -- "$source" "$work_dir/sources"; then
        echo "Active manuscript file omitted from manifest: $source" >&2; exit 1
    fi
done < "$work_dir/active"

report="$work_dir/report.txt"
{
    echo 'Thesis DOCX draft build'
    echo "Source files: $# (explicit order in thesis-files.txt)"
    echo "Source REVIEW TODO notes: $review_notes (omitted from Word; still unresolved)"
    echo 'Excluded: deprecated material, research reports, candidate literature, raw records.'
    echo 'Citations: existing author-year text and approved Markdown bibliography preserved.'
    echo 'Configured output-only parent headings: Chapter 2, Sections 2.1 and 2.2.'
    echo 'Pending: school formatting guide/template; current preliminary pages; final-thesis scope/content.'
    echo 'Pending: confirm Chapter 2 working parent labels and outline Section 2.1.5.'
    echo 'Pagination: update Word table-of-contents fields; visually inspect all rendered pages.'
} > "$report"
if [ -f .agents/skills/build-thesis/assets/reference.docx ]; then
    set -- "$@" --reference-doc=.agents/skills/build-thesis/assets/reference.docx
    echo 'Style reference: supplied reference.docx; institutional compliance still needs checking.' >> "$report"
else
    echo 'Style reference: Pandoc defaults; institutional Word template is missing.' >> "$report"
fi
if ! grep -Fxq 'front-matter.md' "$work_dir/sources"; then
    echo 'Front matter: absent from manifest; historical abstract not imported.' >> "$report"
fi
missing=false
for command_name in pandoc unzip; do
    if ! command -v "$command_name" >/dev/null 2>&1; then
        echo "Missing command: $command_name" >> "$report"; missing=true
    fi
done
if "$needs_svg" && ! command -v rsvg-convert >/dev/null 2>&1; then
    echo 'Missing command: rsvg-convert (SVG figures)' >> "$report"; missing=true
fi
if "$needs_mermaid" && ! command -v mmdc >/dev/null 2>&1; then
    echo 'Missing command: mmdc (Mermaid flowchart; also requires a working browser runtime)' >> "$report"; missing=true
fi
cat "$report"
if "$missing"; then exit 1; fi
if "$check_only"; then
    echo 'Preflight passed. Conversion and rendered-page layout have not been checked.'
    exit 0
fi
if ! pandoc --defaults="$defaults" --resource-path="$resource_path" --fail-if-warnings \
    --output="$work_dir/thesis.docx" "$@" 2> "$work_dir/pandoc.txt"; then
    cat "$work_dir/pandoc.txt" >&2
    echo 'Conversion failed; output DOCX was not replaced.' >&2
    exit 1
fi
unzip -t "$work_dir/thesis.docx" > /dev/null
unzip -p "$work_dir/thesis.docx" word/document.xml > "$work_dir/document.xml"
grep -q 'w:document' "$work_dir/document.xml" || { echo 'Invalid Word document XML' >&2; exit 1; }
if "$needs_svg" || "$needs_mermaid"; then
    unzip -Z1 "$work_dir/thesis.docx" > "$work_dir/zip-entries"
    grep -q '^word/media/' "$work_dir/zip-entries" || { echo 'Expected figure media is missing' >&2; exit 1; }
fi
cat "$work_dir/pandoc.txt" >> "$report"
echo 'DOCX package checks passed. Rendered-page layout has not been visually checked.' >> "$report"
mkdir -p -- "$(dirname -- "$output")"
cp "$report" "${output%.docx}.report.txt"
cp "$work_dir/thesis.docx" "$output"
echo "Created: $output"
echo "Report: ${output%.docx}.report.txt"
