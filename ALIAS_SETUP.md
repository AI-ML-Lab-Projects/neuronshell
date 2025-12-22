# Alias Setup Guide

## ✅ Current Status

**Yes, you can use `gpt 'hello there'` directly!** The aliases have been set up in your `~/.zshrc` file.

## Quick Start

After running the setup script, you can use:

```bash
# Simple usage (fast mode, no embeddings)
gpt 'hello there'
gpt 'explain neural networks'

# With embeddings (use full command or ollama-ai)
./ollama-cli.sh gpt 'hello there'
ollama-ai gpt 'hello there'
```

## Available Commands

### Fast Commands (No Embeddings)
These are set up as aliases with `--no-embeddings` by default:

```bash
gpt 'your question'        # Fast GPT queries
gem 'your question'        # Fast Gemma queries (if model available)
llama 'your question'      # Fast Llama queries (if model available)
```

### Full Commands (With Embeddings)
These use the full script with all features:

```bash
ollama-ai gpt 'your question'       # Full Ollama CLI with embeddings
ollama-ai llama 'your question'     # Full Ollama CLI with embeddings
./ollama-cli.sh gpt 'your question' # Direct script call
```

### Cloud AI Commands
```bash
ai 'your question'         # OpenAI GPT-4o
gemini 'your question'     # Google Gemini
```

### Utility Commands
```bash
restart-ollama             # Restart Ollama service
```

## Current Alias Configuration

The aliases are configured in `~/.zshrc`:

```bash
# Fast commands (no embeddings)
alias gpt='cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ollama-cli.sh gpt --no-embeddings'
alias gem='cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ollama-cli.sh gem --no-embeddings'
alias llama='cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ollama-cli.sh llama --no-embeddings'

# Full commands (with embeddings)
alias ollama-ai='cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ollama-cli.sh'
alias ai='cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ai-cli.sh'
alias gemini='cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./gem-cli.sh'
```

## Using the Commands

### Example 1: Simple Query
```bash
gpt 'hello there'
# Output: Fast response without embeddings
```

### Example 2: Technical Question
```bash
gpt 'explain neural networks'
# Output: Fast response without embeddings
```

### Example 3: With Embeddings
```bash
ollama-ai gpt 'explain neural networks'
# Output: Response with embeddings (slower but enables vector search)
```

### Example 4: Multi-word Prompts
```bash
gpt 'What is the difference between supervised and unsupervised learning?'
# Works perfectly with quotes
```

## Improving the Setup (Optional)

If you want more flexibility (e.g., to pass `--no-embeddings` flag when needed), you can use functions instead of aliases. The improved setup script (`setup-aliases-improved.sh`) creates functions that allow better argument handling:

```bash
# Functions allow:
gpt 'question'                    # Default behavior
gpt 'question' --no-embeddings    # Override with flag
```

To use functions instead of aliases:

1. Remove the alias section from `~/.zshrc`
2. Run: `bash setup-aliases-improved.sh`
3. Reload: `source ~/.zshrc`

## Troubleshooting

### Command Not Found
```bash
# Reload your shell config
source ~/.zshrc

# Or restart your terminal
```

### Alias Conflicts
If you have a system `gpt` command (like `/usr/sbin/gpt` on macOS), the alias will take precedence in your shell. If you need the system command, use the full path:
```bash
/usr/sbin/gpt  # System GPT command
gpt            # Your Neuronshell alias
```

### Check if Alias is Active
```bash
type gpt
# Should show: gpt is an alias for ...
```

## Testing

Test your setup:

```bash
# Test the alias
gpt 'hello there'

# Should output:
# 🤖 Using model: gpt-oss:20b
# 📝 Prompt: hello there
# 🔄 Generating response...
# 🦙: [response]
```

## Summary

✅ **Yes, `gpt 'hello there'` works!**

- **Fast mode**: `gpt 'question'` (no embeddings, ~1-2 seconds)
- **Full mode**: `ollama-ai gpt 'question'` (with embeddings, ~3-5 seconds)
- **From anywhere**: The aliases automatically change to the correct directory
- **Multi-word prompts**: Use quotes: `gpt 'your question here'`

The setup is complete and ready to use!

