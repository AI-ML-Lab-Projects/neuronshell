#!/usr/bin/env bash
# Completely fix .zshrc - remove all Neuronshell entries and add clean functions

SHELL_CONFIG="$HOME/.zshrc"
BACKUP="${SHELL_CONFIG}.backup.$(date +%Y%m%d_%H%M%S)"

# Create backup
cp "$SHELL_CONFIG" "$BACKUP"
echo "✅ Backup created: $BACKUP"

# Remove ALL Neuronshell related entries (aliases, functions, comments)
# Remove lines containing Neuronshell, and function definitions
sed -i.bak2 '/Neuronshell/d; /^gpt(/d; /^gem(/d; /^llama(/d; /^ollama-ai(/d; /^ai(/d; /^gemini(/d; /^restart-ollama(/d; /alias gpt=/d; /alias gem=/d; /alias llama=/d; /alias ollama-ai=/d; /alias ai=/d; /alias gemini=/d; /alias restart-ollama=/d' "$SHELL_CONFIG"

# Remove any broken function definitions at the start
sed -i.bak3 '/^[[:space:]]*cd.*neuronshell$/,/^}$/d' "$SHELL_CONFIG"

# Add clean functions at the end
cat >> "$SHELL_CONFIG" << 'FUNCTIONS'

# ============================================
# Neuronshell Functions
# ============================================
gpt() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ollama-cli.sh gpt "$@"
}

gem() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ollama-cli.sh gem "$@"
}

llama() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell && ./ollama-cli.sh llama "$@"
}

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

echo "✅ .zshrc cleaned and functions added"
echo ""
echo "🔄 Now run in your terminal:"
echo "   unalias gpt 2>/dev/null; source ~/.zshrc"
echo ""
echo "📋 Then test:"
echo "   gpt 'hello there'"
