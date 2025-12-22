#!/usr/bin/env bash
# Add subl alias for Sublime Text

SHELL_CONFIG="$HOME/.zshrc"

# Find Sublime Text
SUBLIME_PATH=""
if [ -f "/Applications/Sublime Text.app/Contents/SharedSupport/bin/subl" ]; then
    SUBLIME_PATH="/Applications/Sublime Text.app/Contents/SharedSupport/bin/subl"
elif [ -f "/Applications/Sublime Text.app/Contents/SharedSupport/bin/subl" ]; then
    SUBLIME_PATH="/Applications/Sublime Text.app/Contents/SharedSupport/bin/subl"
else
    # Try to find it
    FOUND=$(find /Applications -name "Sublime Text.app" -type d 2>/dev/null | head -1)
    if [ -n "$FOUND" ] && [ -f "$FOUND/Contents/SharedSupport/bin/subl" ]; then
        SUBLIME_PATH="$FOUND/Contents/SharedSupport/bin/subl"
    fi
fi

if [ -z "$SUBLIME_PATH" ]; then
    echo "⚠️  Sublime Text command-line tool not found."
    echo "   Creating alias that opens the app directly..."
    
    # Check if app exists
    APP_PATH=$(find /Applications -name "Sublime Text.app" -type d 2>/dev/null | head -1)
    if [ -z "$APP_PATH" ]; then
        echo "❌ Sublime Text.app not found in /Applications"
        echo "   Please install Sublime Text or provide the path"
        exit 1
    fi
    
    # Create alias using open command
    if grep -q "^alias subl=" "$SHELL_CONFIG" 2>/dev/null; then
        echo "⚠️  subl alias already exists"
        grep "^alias subl=" "$SHELL_CONFIG"
        read -p "Replace it? (y/n): " REPLACE
        if [[ "$REPLACE" =~ ^[Yy]$ ]]; then
            sed -i.bak '/^alias subl=/d' "$SHELL_CONFIG"
        else
            exit 0
        fi
    fi
    
    cat >> "$SHELL_CONFIG" << ALIAS

# Sublime Text alias - Open files/folders in Sublime Text
alias subl='open -a "Sublime Text"'
ALIAS
    
    echo "✅ Added 'alias subl='open -a \"Sublime Text\"'' to $SHELL_CONFIG"
else
    # Use the actual subl command
    if grep -q "^alias subl=" "$SHELL_CONFIG" 2>/dev/null; then
        echo "⚠️  subl alias already exists"
        grep "^alias subl=" "$SHELL_CONFIG"
        read -p "Replace it? (y/n): " REPLACE
        if [[ "$REPLACE" =~ ^[Yy]$ ]]; then
            sed -i.bak '/^alias subl=/d' "$SHELL_CONFIG"
        else
            exit 0
        fi
    fi
    
    # Add alias pointing to the actual subl command
    cat >> "$SHELL_CONFIG" << ALIAS

# Sublime Text alias - Use Sublime Text command-line tool
alias subl='$SUBLIME_PATH'
ALIAS
    
    echo "✅ Added 'alias subl' pointing to: $SUBLIME_PATH"
fi

echo ""
echo "🔄 To use immediately, run:"
echo "   source ~/.zshrc"
echo ""
echo "📋 Then test:"
echo "   subl .              # Open current directory"
echo "   subl file.txt       # Open a file"
echo "   subl .              # Open current folder"
