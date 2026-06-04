#!/usr/bin/env bash

set -euo pipefail

file=""
prompt=""

while getopts "f:" opt; do
  case $opt in
    f) file="$OPTARG" ;;
  esac
done

shift $((OPTIND - 1))
prompt="$*"

if [[ -n "$file" ]]; then
  content=$(cat "$file")

  prompt=$(cat <<EOF
You are analyzing the following file.

Filename: $file

$content

Question:
$prompt
EOF
)
fi

json=$(jq -n \
  --arg prompt "$prompt" \
  '{
    model: "openrouter/free",
    messages: [
      {
        role: "user",
        content: $prompt
      }
    ]
  }')

curl -fsS https://openrouter.ai/api/v1/chat/completions \
  -H "Authorization: Bearer $OPENROUTER_API_KEY" \
  -H "Content-Type: application/json" \
  -d "$json" \
| jq -r '.choices[0].message.content'
