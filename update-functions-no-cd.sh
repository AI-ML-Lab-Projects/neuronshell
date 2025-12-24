#!/usr/bin/env bash
# Update functions to use absolute paths instead of changing directories

SCRIPT_DIR="/Users/dang.hoang/AI-Projects/neuron-shell/neuronshell"
SHELL_CONFIG="$HOME/.zshrc"

# Backup
cp "$SHELL_CONFIG" "${SHELL_CONFIG}.backup.$(date +%Y%m%d_%H%M%S)"

# Remove old Neuronshell functions
sed -i.bak '/# ============================================/,/^restart-ollama()/d' "$SHELL_CONFIG" 2>/dev/null
sed -i.bak '/^gpt()/,/^}$/d; /^gem()/,/^}$/d; /^llama()/,/^}$/d; /^ollama-ai()/,/^}$/d; /^ai()/,/^}$/d; /^gemini()/,/^}$/d; /^restart-ollama()/,/^}$/d' "$SHELL_CONFIG" 2>/dev/null

# Add functions with absolute paths (no cd)
cat >> "$SHELL_CONFIG" << FUNCTIONS

# ============================================
# Neuronshell Functions (work from any directory)
# ============================================
gpt() {
    "$SCRIPT_DIR/ollama-cli.sh" gpt "$@"
}

gem() {
    "$SCRIPT_DIR/ollama-cli.sh" gem "$@"
}

llama() {
    "$SCRIPT_DIR/ollama-cli.sh" llama "$@"
}

ollama-ai() {
    "$SCRIPT_DIR/ollama-cli.sh" "$@"
}

ai() {
    "$SCRIPT_DIR/ai-cli.sh" "$@"
}

gemini() {
    "$SCRIPT_DIR/gem-cli.sh" "$@"
}

restart-ollama() {
    "$SCRIPT_DIR/restart-ollama.sh" "$@"
}
FUNCTIONS

echo "✅ Updated functions to use absolute paths (no directory change)"
echo ""
echo "🔄 Run: source ~/.zshrc"
