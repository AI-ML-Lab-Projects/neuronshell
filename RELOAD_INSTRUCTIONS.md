# Reload Instructions - Fix Your Terminal

## ✅ .zshrc Has Been Fixed

The `.zshrc` file has been cleaned and proper functions have been added.

## 🔄 What You Need to Do

**In your terminal, run these commands:**

```bash
# Step 1: Remove any existing aliases from current session
unalias gpt gem llama ollama-ai ai gemini restart-ollama 2>/dev/null

# Step 2: Reload your shell configuration
source ~/.zshrc

# Step 3: Verify it's now a function (not alias)
type gpt
# Should show: "gpt is a shell function"

# Step 4: Test it
gpt 'hello there'
```

## 🚀 Quick One-Liner

Copy and paste this entire line:

```bash
unalias gpt gem llama ollama-ai ai gemini restart-ollama 2>/dev/null; source ~/.zshrc && gpt 'hello there'
```

## ✅ Expected Output

After running the commands, you should see:

```
🤖 Using model: gpt-oss:20b
📝 Prompt: hello there
🔄 Generating response...
🦙: Hello! 👋 How can I help you today?
```

## 🔍 Troubleshooting

### If you still see "gpt: unknown command"

1. **Check if function is loaded:**
   ```bash
   type gpt
   # Should show: "gpt is a shell function"
   ```

2. **If it shows "gpt is an alias":**
   ```bash
   unalias gpt
   source ~/.zshrc
   ```

3. **If it shows system command:**
   ```bash
   which gpt
   # If it shows /usr/sbin/gpt, the function should override it
   # Try: hash -r && source ~/.zshrc
   ```

4. **Restart terminal:**
   - Close and reopen your terminal
   - Functions will load automatically from `.zshrc`

### Verify .zshrc is correct

```bash
# Check functions are defined
grep -A 3 "^gpt()" ~/.zshrc

# Check for syntax errors
zsh -n ~/.zshrc
# Should show nothing if OK
```

## 📋 Available Commands After Reload

```bash
gpt 'your question'              # ✅ Works!
ollama-ai gpt 'question'         # Alternative
ai 'question'                    # OpenAI
gemini 'question'                # Google Gemini
```

## 🎯 The Fix

- ✅ Removed all broken function definitions
- ✅ Removed all old aliases  
- ✅ Added clean, working functions
- ✅ Functions properly handle arguments with `"$@"`

The functions are now in your `.zshrc` and will work in new terminals automatically!

