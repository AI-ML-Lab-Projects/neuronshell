# Fix Aliases - Quick Guide

## Problem
The aliases aren't working properly because:
1. Old aliases are still loaded in your shell session
2. Aliases don't handle arguments as well as functions

## Solution

### Step 1: Remove Old Aliases and Reload

In your terminal, run:

```bash
# Remove old aliases from current session
unalias gpt gem llama ollama-ai ai gemini restart-ollama 2>/dev/null

# Reload your shell config
source ~/.zshrc
```

### Step 2: Verify Functions are Loaded

```bash
type gpt
# Should show: gpt is a shell function
# NOT: gpt is an alias
```

### Step 3: Test

```bash
gpt 'hello there'
# Should work now!
```

## Quick Fix Script

Or run the fix script:

```bash
cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell
bash fix-aliases-proper.sh
source ~/.zshrc
```

## What Changed

The setup now uses **functions** instead of **aliases**:

- ✅ Functions properly handle arguments: `gpt 'hello there'`
- ✅ Can pass flags: `gpt 'question' --no-embeddings`
- ✅ Better argument parsing

## Available Commands

After reloading:

```bash
gpt 'your question'              # Works with embeddings (default)
gpt 'question' --no-embeddings   # Fast mode
ollama-ai gpt 'question'         # Alternative syntax
ai 'question'                    # OpenAI GPT-4o
gemini 'question'                # Google Gemini
```

## If Still Not Working

1. **Check for conflicts**: `which gpt` - should not show `/usr/sbin/gpt`
2. **Restart terminal**: Close and reopen your terminal
3. **Manual check**: `grep -A 5 "gpt()" ~/.zshrc` - should show function definition

## Current Configuration

Functions are defined in `~/.zshrc`:

```bash
gpt() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ollama-cli.sh gpt "$@"
}
```

The `"$@"` passes all arguments properly, so `gpt 'hello there'` works correctly.

