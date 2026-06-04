#!/usr/bin/env bash

set -euo pipefail

show_model=false

file=""
prompt=""

while getopts "f:m" opt; do
  case $opt in
    f) file="$OPTARG" ;;
    m) show_model=true ;;
    *) echo "Invalid option" >&2; exit 1 ;;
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

response=$(curl -fsS https://openrouter.ai/api/v1/chat/completions \
  -H "Authorization: Bearer $OPENROUTER_API_KEY" \
  -H "Content-Type: application/json" \
  -d "$json")

if $show_model; then
  echo "Model: $(echo "$response" | jq -r '.model')"
fi

echo "$response" | jq -r '.choices[0].message.content'
