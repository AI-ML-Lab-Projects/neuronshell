#!/usr/bin/env bash
# Add pip -> pip3 alias to .zshrc

SHELL_CONFIG="$HOME/.zshrc"

# Check if alias already exists
if grep -q "^alias pip=" "$SHELL_CONFIG" 2>/dev/null; then
    echo "⚠️  pip alias already exists in $SHELL_CONFIG"
    echo "   Current alias:"
    grep "^alias pip=" "$SHELL_CONFIG"
    echo ""
    read -p "Replace it? (y/n): " REPLACE
    if [[ "$REPLACE" =~ ^[Yy]$ ]]; then
        # Remove old alias
        sed -i.bak '/^alias pip=/d' "$SHELL_CONFIG"
        echo "✅ Removed old alias"
    else
        echo "✅ Keeping existing alias"
        exit 0
    fi
fi

# Add pip alias
cat >> "$SHELL_CONFIG" << 'ALIAS'

# Pip alias - Use pip3 when pip is called
alias pip='pip3'
ALIAS

echo "✅ Added 'alias pip=pip3' to $SHELL_CONFIG"
echo ""
echo "🔄 To use immediately, run:"
echo "   source ~/.zshrc"
echo ""
echo "📋 Or restart your terminal"
