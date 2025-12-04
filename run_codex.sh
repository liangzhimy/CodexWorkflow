#!/bin/bash

# Configuration
PROMPT_FILE="doc/flow_prompt.md"
CODEX_CMD="codex"

# Check if prompt file exists
if [ ! -f "$PROMPT_FILE" ]; then
    echo "Error: Prompt file '$PROMPT_FILE' not found!"
    exit 1
fi

echo "Reading prompt from $PROMPT_FILE..."
PROMPT_CONTENT=$(cat "$PROMPT_FILE")

echo "Launching Codex..."
# Execute Codex with the prompt
# Using --dangerously-bypass-approvals-and-sandbox to allow file writes and command execution
"$CODEX_CMD" exec --dangerously-bypass-approvals-and-sandbox  "$PROMPT_CONTENT"
