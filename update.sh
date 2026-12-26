#!/bin/sh
# Moves a formula on to another release, such as: sh update.sh goedit v0.6.1
# It puts the version in each url, and works out the sha256 that follows.
set -eu
formula=$(dirname "$0")/Formula/${1:?which formula?}.rb
new=${2:?which version?}
new=${new#v}
old=$(sed -n 's/^ *url .*[^0-9.]\([0-9][0-9]*\.[0-9][0-9.]*[0-9]\).*/\1/p' "$formula" | head -1)
[ -n "$old" ] || { echo "there's no version in the first url of $formula" >&2; exit 1; }

made=$(mktemp)
file=$(mktemp)
trap 'rm -f "$made" "$file"' EXIT
while IFS= read -r line; do
  case $line in
    *' url "'*)
      line=$(printf '%s\n' "$line" | sed "s/$(printf %s "$old" | sed 's/\./\\./g')/$new/g")
      curl -fsSL --retry 3 -o "$file" "$(printf '%s\n' "$line" | cut -d'"' -f2)"
      ;;
    *' sha256 "'*)
      line=$(printf '%s\n' "$line" | cut -d'"' -f1)\"$(shasum -a 256 "$file" | cut -d' ' -f1)\"
      ;;
  esac
  printf '%s\n' "$line"
done < "$formula" > "$made"
cat "$made" > "$formula"
