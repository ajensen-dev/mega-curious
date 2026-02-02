#!/bin/bash

# Ralph Wiggum Loop Script
# Continuously runs Claude Code until the task is complete

set -e

# Configuration
PROMPT_FILE="prompt.md"
LOG_FILE="ralph_loop.log"
MAX_ITERATIONS=${MAX_ITERATIONS:-100}  # Safety limit
ITERATION=0

echo "🔄 Starting Ralph Loop..."
echo "📝 Prompt file: $PROMPT_FILE"
echo "🛡️  Max iterations: $MAX_ITERATIONS"
echo ""

# Check if prompt.md exists
if [ ! -f "$PROMPT_FILE" ]; then
    echo "❌ Error: $PROMPT_FILE not found"
    exit 1
fi

# Check if Claude Code is available
if ! command -v claude &> /dev/null; then
    echo "❌ Error: 'claude' command not found. Install Claude Code first."
    exit 1
fi

# Main loop
while true; do
    ITERATION=$((ITERATION + 1))
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "🔁 Iteration $ITERATION of $MAX_ITERATIONS"
    echo "⏰ $(date '+%Y-%m-%d %H:%M:%S')"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    # Run Claude Code with the prompt
    cat "$PROMPT_FILE" | claude -p 2>&1 | tee -a "$LOG_FILE"
    
    EXIT_CODE=$?
    
    # Check for completion (customize this based on your success criteria)
    if grep -q "all tasks.*checked off\|implementation complete\|✓ All tasks complete" "$LOG_FILE" 2>/dev/null; then
        echo ""
        echo "✅ SUCCESS: All tasks appear to be complete!"
        echo "📊 Completed in $ITERATION iterations"
        exit 0
    fi
    
    # Safety limit
    if [ $ITERATION -ge $MAX_ITERATIONS ]; then
        echo ""
        echo "⚠️  WARNING: Reached maximum iteration limit ($MAX_ITERATIONS)"
        echo "💰 Consider reviewing progress before continuing"
        exit 1
    fi
    
    # Brief pause to avoid hammering the API
    sleep 2
done
