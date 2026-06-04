#!/usr/bin/env bash

prompt="$1"

curl -fsS https://openrouter.ai/api/v1/chat/completions \
  -H "Authorization: Bearer $OPENROUTER_API_KEY" \
  -H "Content-Type: application/json" \
  -d "$(jq -n \
    --arg prompt "$prompt" \
    '{
      model: "openrouter/free",
      messages: [
        {
          role: "user",
          content: $prompt
        }
      ]
    }')" \
  | jq -r '.choices[0].message.content'
