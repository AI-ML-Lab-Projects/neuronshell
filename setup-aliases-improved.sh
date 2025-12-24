#!/usr/bin/env bash
# Improved aliases setup - allows passing arguments properly

SCRIPT_DIR="/Users/dang.hoang/AI-Projects/neuron-shell/neuronshell"
SHELL_CONFIG="$HOME/.zshrc"

# Function-based approach (better for argument handling)
cat >> "$SHELL_CONFIG" << 'FUNCTIONS'

# Neuronshell functions - Better argument handling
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

echo "✅ Improved functions added to $SHELL_CONFIG"
echo ""
echo "📋 Usage examples:"
echo "   gpt 'hello there'                    # Simple query"
echo "   gpt 'question' --no-embeddings        # Fast mode"
echo "   gpt 'question'                       # With embeddings (default)"
echo ""
echo "🔄 Run: source $SHELL_CONFIG"
