#!/bin/bash

# Configuration
# Use the current directory as the watched directory
WATCH_DIR="$(pwd)"
PROMPT_FILE="doc/flow_prompt.md"
# Use the full path found earlier, or just 'codex' if it's in the PATH when running.
# Using 'codex' assumes it's in the user's PATH.
CODEX_CMD="codex"

# Function to get current commit hash
get_commit_hash() {
    git -C "$WATCH_DIR" rev-parse HEAD
}

# Check if git repo exists
if ! git -C "$WATCH_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "Error: $WATCH_DIR is not a git repository."
    exit 1
fi

# Initial state
LAST_HASH=$(get_commit_hash)
echo "Starting Git Monitor..."
echo "Watching Directory: $WATCH_DIR"
echo "Initial Commit: $LAST_HASH"
echo "Press Ctrl+C to stop."

while true; do
    # Check every 2 seconds
    sleep 2
    
    CURRENT_HASH=$(get_commit_hash)

    if [ "$CURRENT_HASH" != "$LAST_HASH" ]; then
        echo "--------------------------------------------------"
        echo "New commit detected!"
        echo "Old Hash: $LAST_HASH"
        echo "New Hash: $CURRENT_HASH"
        
        # Update hash immediately so we don't trigger again for the same commit
        LAST_HASH=$CURRENT_HASH
        
        # Check if prompt file exists
        if [ -f "$PROMPT_FILE" ]; then
            echo "Reading prompt from $PROMPT_FILE..."
            PROMPT_CONTENT=$(cat "$PROMPT_FILE")
            
            echo "Launching Codex with prompt..."
            # Call codex with the prompt as an argument
            # This matches the user's "Thinking" about using command line args
            # Call codex in background
            "$CODEX_CMD" --dangerously-bypass-approvals-and-sandbox exec "$PROMPT_CONTENT" >> codex_output.log 2>&1 &
            echo "Codex launched in background (PID: $!). Output logged to codex_output.log"
        else
            echo "Error: Prompt file '$PROMPT_FILE' not found!"
        fi
        echo "Resuming monitoring..."
    fi
done
