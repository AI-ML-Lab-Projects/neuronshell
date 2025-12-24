# Gem Command Guide

## Overview

The `gem` command is a shortcut alias/function that uses the **Gemini 3 Flash Preview** model via Ollama. It's designed for fast, efficient AI interactions.

## Current Configuration

- **Command**: `gem`
- **Model**: `gemini-3-flash-preview:latest`
- **Provider**: Google Gemini (via Ollama)
- **Type**: Fast, lightweight model
- **Best For**: Quick questions, simple tasks, fast responses

## How It Works

### 1. Model Detection
The script automatically finds the Gemini model:
```bash
# Script searches for models containing "gemini"
GEM_MODEL=$(find_model "gemini")
# Falls back to: gemini-3-flash-preview:latest
```

### 2. Function Definition
The `gem` function is defined in your `~/.zshrc`:
```bash
gem() {
    "/Users/dang.hoang/AI-Projects/neuron-shell/neuronshell/ollama-cli.sh" gem "$@"
}
```

### 3. Usage
```bash
# Basic usage
gem "your question here"

# With options
gem "question" --no-embeddings  # Faster, skip embeddings

# From any directory
cd ~/Documents
gem "summarize this document"
```

## Usage Examples

### Quick Questions
```bash
# Simple queries
gem "What is machine learning?"
gem "Explain neural networks briefly"
gem "Hello, how are you?"
```

### Code Help
```bash
# Code generation
gem "Write a Python function to calculate factorial"

# Code review
gem "Review this code: $(cat script.py)"

# Debugging
gem "Why is my PyTorch model not training?"
```

### Technical Questions
```bash
# AI/ML concepts
gem "What is the difference between CNNs and RNNs?"
gem "Explain transformer architecture"
gem "How does backpropagation work?"
```

### Fast Mode (No Embeddings)
```bash
# Skip embeddings for speed (~1-2 seconds)
gem "quick question" --no-embeddings

# Batch processing
for q in "q1" "q2" "q3"; do
    gem "$q" --no-embeddings
done
```

## Model Information

### Gemini 3 Flash Preview
- **Model Name**: `gemini-3-flash-preview:latest`
- **Type**: Fast, efficient language model
- **Provider**: Google Gemini
- **Access**: Via Ollama (local)
- **Speed**: ⚡ Fast responses
- **Use Case**: Quick questions, simple tasks

### Check Model Status
```bash
# List available models
ollama list

# Show model details
ollama show gemini-3-flash-preview:latest

# Check if model is loaded
ollama ps
```

## Comparison with Other Commands

| Command | Model | Size | Speed | Best For |
|---------|-------|------|-------|----------|
| `gem` | gemini-3-flash-preview | Small | ⚡ Fast | Quick questions, simple tasks |
| `gpt` | gpt-oss:20b | 13 GB | 🐌 Slower | Complex analysis, detailed responses |
| `llama` | llama3.2:latest | 2 GB | ⚖️ Balanced | General conversations |

## Features

### ✅ What Gem Supports

1. **Fast Responses**: Optimized for quick answers
2. **File Input**: Can process file contents via command substitution
3. **Command Detection**: Can detect and execute shell commands
4. **Embeddings**: Optional embedding generation for vector search
5. **Conversation Storage**: Saves all interactions to `./outputs/`
6. **GPU Acceleration**: Uses GPU automatically (if available)

### 📋 Command Options

```bash
gem "question"                    # With embeddings (default)
gem "question" --no-embeddings    # Fast mode (no embeddings)
gem "question"                    # Works from any directory
```

## Output Files

All `gem` conversations are saved to:
```
outputs/
├── ollama_response_TIMESTAMP.txt      # Conversation text
└── ollama_response_TIMESTAMP_faiss.json  # Vector embeddings
```

## Troubleshooting

### Command Not Found
```bash
# Reload shell config
source ~/.zshrc

# Or restart terminal
```

### Model Not Found
```bash
# Pull the model
ollama pull gemini-3-flash-preview:latest

# Check if it's available
ollama list | grep gemini
```

### Slow Responses
```bash
# Use --no-embeddings for speed
gem "question" --no-embeddings

# Check GPU usage
ollama ps
# Should show: 100% GPU
```

## Advanced Usage

### Processing Files
```bash
# Read file content
gem "Summarize: $(cat document.txt)"

# Code review
gem "Review: $(cat code.py)"

# Multiple files
for file in *.txt; do
    gem "Analyze: $(cat "$file")" --no-embeddings
done
```

### Combining with Other Tools
```bash
# Pipe output
ls -la | gem "Analyze these files"

# Process command output
git log --oneline | gem "Summarize these commits"
```

### Batch Processing
```bash
# Process multiple questions
questions=("What is AI?" "What is ML?" "What is DL?")
for q in "${questions[@]}"; do
    gem "$q" --no-embeddings
done
```

## Performance Tips

1. **Use `--no-embeddings`** for faster responses when you don't need vector search
2. **Keep model loaded**: The model stays in memory after first use (check with `ollama ps`)
3. **GPU acceleration**: Automatically uses GPU if available (check with `ollama ps`)

## Example Session

```bash
$ gem "What is a transformer?"
🤖 Using model: gemini-3-flash-preview:latest
📝 Prompt: what is a transformer?
🔄 Generating response...
🦙: A transformer is a deep learning architecture that uses attention mechanisms...

$ gem "Explain it simply" --no-embeddings
🤖 Using model: gemini-3-flash-preview:latest
📝 Prompt: explain it simply
🔄 Generating response...
🦙: Think of a transformer like a smart reader that can focus on important parts...
```

## Summary

The `gem` command is your **fast AI assistant** powered by Gemini 3 Flash Preview:
- ⚡ **Fast**: Quick responses for simple tasks
- 🎯 **Efficient**: Lightweight model, low resource usage
- 🔧 **Flexible**: Works from any directory, supports file input
- 💾 **Persistent**: Saves all conversations for later reference

Perfect for quick questions, code snippets, and fast AI interactions!

