#!/bin/bash

repo_root=$(git rev-parse --show-toplevel)

grep -E '^!/.+\.gitignore$' .gitignore | while read -r line; do
  path=$(echo "$line" | sed 's/^!//')
  abs_path="$repo_root/$path"
  # Only process files inside the repo
  if [[ "$abs_path" == "$repo_root"* ]]; then
    dir=$(dirname "$abs_path")
    mkdir -p "$dir"
    if [ ! -f "$abs_path" ]; then
      echo "# Placeholder to keep this directory in git" > "$abs_path"
      echo "Created $abs_path"
      git add -f "$abs_path"
      echo "Force-added $abs_path to git"
    fi
  else
    echo "Skipped $path (outside repo)"
  fi
done
