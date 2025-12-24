#!/usr/bin/env bash
# Properly fix aliases by removing old ones and adding functions

SCRIPT_DIR="/Users/dang.hoang/AI-Projects/neuron-shell/neuronshell"
SHELL_CONFIG="$HOME/.zshrc"

# Create backup
cp "$SHELL_CONFIG" "${SHELL_CONFIG}.backup.$(date +%Y%m%d_%H%M%S)"

# Remove old Neuronshell section (both aliases and functions)
sed -i.bak '/# Neuronshell/,/^restart-ollama()/d' "$SHELL_CONFIG" 2>/dev/null
# Also remove any remaining alias lines
sed -i.bak '/alias gpt=/d; /alias gem=/d; /alias llama=/d; /alias ollama-ai=/d; /alias ai=/d; /alias gemini=/d; /alias restart-ollama=/d' "$SHELL_CONFIG" 2>/dev/null

# Add clean functions
cat >> "$SHELL_CONFIG" << 'FUNCTIONS'

# Neuronshell functions - Added $(date)
# Fast commands (default with embeddings, can use --no-embeddings for speed)
gpt() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ollama-cli.sh gpt "$@"
}

gem() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ollama-cli.sh gem "$@"
}

llama() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ollama-cli.sh llama "$@"
}

# Full commands
ollama-ai() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ollama-cli.sh "$@"
}

ai() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ai-cli.sh "$@"
}

gemini() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./gem-cli.sh "$@"
}

restart-ollama() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./restart-ollama.sh "$@"
}
FUNCTIONS

echo "✅ Fixed! Functions added to $SHELL_CONFIG"
echo ""
echo "🔄 Please run in your terminal:"
echo "   source ~/.zshrc"
echo ""
echo "📋 Then test:"
echo "   gpt 'hello there'"
echo "   ollama-ai gpt 'hello there'"
