#!/usr/bin/env bash
# Fix aliases to use functions for proper argument handling

SCRIPT_DIR="/Users/dang.hoang/AI-Projects/neuron-shell/neuronshell"
SHELL_CONFIG="$HOME/.zshrc"

# Remove old aliases if they exist
sed -i.bak '/# Neuronshell aliases/,/alias restart-ollama=/d' "$SHELL_CONFIG" 2>/dev/null

# Add functions (better for argument handling)
cat >> "$SHELL_CONFIG" << 'FUNCTIONS'

# Neuronshell functions - Proper argument handling
# Fast commands (no embeddings by default, but can override)
gpt() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell
    ./ollama-cli.sh gpt "$@"
}

gem() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell
    ./ollama-cli.sh gem "$@"
}

llama() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell
    ./ollama-cli.sh llama "$@"
}

# Full commands (with embeddings)
ollama-ai() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell
    ./ollama-cli.sh "$@"
}

ai() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell
    ./ai-cli.sh "$@"
}

gemini() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell
    ./gem-cli.sh "$@"
}

restart-ollama() {
    cd /Users/dang.hoang/AI-Projects/neuron-shell/neuronshell
    ./restart-ollama.sh "$@"
}
FUNCTIONS

echo "✅ Fixed! Functions added to $SHELL_CONFIG"
echo ""
echo "🔄 Now run: source ~/.zshrc"
echo ""
echo "📋 Then test with:"
echo "   gpt 'hello there'"
echo "   gpt 'question' --no-embeddings"
