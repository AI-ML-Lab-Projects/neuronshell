#!/usr/bin/env bash
# Setup aliases for Neuronshell commands
# Run this script: source setup-aliases.sh

SCRIPT_DIR="/Users/dang.hoang/AI-Projects/neuron-shell/neuronshell"
SHELL_CONFIG=""

# Detect shell and config file
if [[ "$SHELL" == *"zsh"* ]]; then
    SHELL_CONFIG="$HOME/.zshrc"
elif [[ "$SHELL" == *"bash"* ]]; then
    SHELL_CONFIG="$HOME/.bashrc"
    # macOS might use .bash_profile instead
    if [[ ! -f "$HOME/.bashrc" ]] && [[ -f "$HOME/.bash_profile" ]]; then
        SHELL_CONFIG="$HOME/.bash_profile"
    fi
fi

if [[ -z "$SHELL_CONFIG" ]]; then
    echo "❌ Could not detect shell config file"
    exit 1
fi

echo "📝 Setting up aliases in: $SHELL_CONFIG"
echo ""

# Check if aliases already exist
if grep -q "# Neuronshell aliases" "$SHELL_CONFIG" 2>/dev/null; then
    echo "⚠️  Aliases already exist in $SHELL_CONFIG"
    echo "   Remove the old section and run again, or manually edit the file"
    exit 1
fi

# Create backup
cp "$SHELL_CONFIG" "${SHELL_CONFIG}.backup.$(date +%Y%m%d_%H%M%S)" 2>/dev/null || touch "$SHELL_CONFIG"

# Add aliases
cat >> "$SHELL_CONFIG" << ALIASES

# Neuronshell aliases - Added $(date)
# Local AI Models (Ollama) - Fast commands without embeddings
alias gem='cd $SCRIPT_DIR && ./ollama-cli.sh gem --no-embeddings'
alias llama='cd $SCRIPT_DIR && ./ollama-cli.sh llama --no-embeddings'
alias gpt='cd $SCRIPT_DIR && ./ollama-cli.sh gpt --no-embeddings'

# General AI Commands - With embeddings and full features
alias ollama-ai='cd $SCRIPT_DIR && ./ollama-cli.sh'
alias ai='cd $SCRIPT_DIR && ./ai-cli.sh'
alias gemini='cd $SCRIPT_DIR && ./gem-cli.sh'

# Utility Commands
alias restart-ollama='cd $SCRIPT_DIR && ./restart-ollama.sh'
ALIASES

echo "✅ Aliases added to $SHELL_CONFIG"
echo ""
echo "📋 Added aliases:"
echo "   gpt 'your question'        - Fast GPT queries (no embeddings)"
echo "   ollama-ai 'question'       - Full Ollama CLI (with embeddings)"
echo "   ai 'question'              - OpenAI GPT-4o"
echo "   gemini 'question'          - Google Gemini"
echo ""
echo "🔄 To use immediately, run:"
echo "   source $SHELL_CONFIG"
echo ""
echo "   Or restart your terminal"
