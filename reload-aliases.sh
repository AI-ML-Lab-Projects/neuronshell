#!/usr/bin/env bash
# Remove old aliases and reload functions

# Remove all Neuronshell aliases from current session
unalias gpt 2>/dev/null
unalias gem 2>/dev/null
unalias llama 2>/dev/null
unalias ollama-ai 2>/dev/null
unalias ai 2>/dev/null
unalias gemini 2>/dev/null
unalias restart-ollama 2>/dev/null

# Reload zshrc
source ~/.zshrc

echo "✅ Aliases removed, functions loaded"
echo ""
echo "Test with:"
echo "  gpt 'hello there'"
echo "  type gpt  # Should show 'gpt is a function'"
