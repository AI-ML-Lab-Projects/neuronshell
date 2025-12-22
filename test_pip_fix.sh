#!/bin/bash
# Test pip command handling

COMMAND="pip install torch"
CMD_NAME=$(echo "$COMMAND" | awk '{print $1}')

echo "Testing command: $COMMAND"
echo "Command name: $CMD_NAME"

if ! command -v "$CMD_NAME" >/dev/null 2>&1; then
  echo "⚠️  '$CMD_NAME' not found. Looking for alternatives..."
  if [[ "$CMD_NAME" == "pip" ]]; then
    if command -v pip3 >/dev/null 2>&1; then
      echo "✅ Found pip3, using it instead"
      COMMAND=$(echo "$COMMAND" | sed "s/^pip /pip3 /")
      echo "Updated command: $COMMAND"
    elif command -v python3 >/dev/null 2>&1; then
      echo "✅ Found python3, using python3 -m pip instead"
      COMMAND=$(echo "$COMMAND" | sed "s/^pip /python3 -m pip /")
      echo "Updated command: $COMMAND"
    fi
  fi
fi
