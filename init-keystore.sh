#!/bin/bash
set -e

# Wait for any prior initialization to be safe (small sleep)
sleep 1

# Ensure keystore exists
if [ ! -f config/elasticsearch.keystore ]; then
  echo ">>> Creating Elasticsearch keystore..."
  elasticsearch-keystore create
fi

# Add dd_api_key if not already present
if ! elasticsearch-keystore list | grep -q dd_api_key; then
  if [ -z "$DD_API_KEY" ]; then
    echo ">>> WARNING: DD_API_KEY not set in environment. Keystore not updated."
  else
    echo ">>> Adding DD_API_KEY to keystore..."
    echo "$DD_API_KEY" | elasticsearch-keystore add -x dd_api_key
  fi
fi

echo ">>> Keystore setup complete."
