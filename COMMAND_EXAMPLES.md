# Ollama CLI - Command Examples

This document provides practical examples of using the `ollama-cli.sh` script based on actual testing and current system configuration.

## Quick Reference

```bash
# Basic syntax
./ollama-cli.sh [MODEL] [OPTIONS] "your prompt"
./ollama-cli.sh [ollama-command] [args...]  # For Ollama management
```

## 1. Basic Queries

### Simple Questions
```bash
# With embeddings (default - slower but enables vector search)
./ollama-cli.sh gpt "What is artificial intelligence?"

# Without embeddings (faster - recommended for quick queries)
./ollama-cli.sh gpt "Hello, how are you?" --no-embeddings

# Using full model name
./ollama-cli.sh gpt-oss:20b "Explain quantum computing"
```

### Multi-word Prompts
```bash
# Always use quotes for multi-word prompts
./ollama-cli.sh gpt "What are the differences between supervised and unsupervised learning?"

./ollama-cli.sh gpt "How do transformers work in natural language processing?"
```

## 2. Ollama Management Commands

These commands are passed directly to Ollama:

```bash
# List all available models
./ollama-cli.sh list

# Show currently running models
./ollama-cli.sh ps

# Pull/download a new model
./ollama-cli.sh pull llama3.2:latest
./ollama-cli.sh pull gemma3:270m

# Start Ollama server (if not running)
./ollama-cli.sh serve

# Remove a model
./ollama-cli.sh rm model-name

# Show model information
./ollama-cli.sh show gpt-oss:20b
```

## 3. Technical & AI Questions

### Neural Networks
```bash
# Basic concepts
./ollama-cli.sh gpt "Create a CNN for image classification"

./ollama-cli.sh gpt "Explain backpropagation in neural networks"

./ollama-cli.sh gpt "What is the difference between RNN and LSTM?"
```

### Machine Learning
```bash
./ollama-cli.sh gpt "Explain transfer learning with examples"

./ollama-cli.sh gpt "How does gradient descent work?"

./ollama-cli.sh gpt "What is overfitting and how to prevent it?"
```

### Advanced Topics
```bash
./ollama-cli.sh gpt "Implement neural architecture search (NAS)"

./ollama-cli.sh gpt "Create a Vision Transformer (ViT) model"

./ollama-cli.sh gpt "Build a Graph Neural Network (GNN)"

./ollama-cli.sh gpt "Explain knowledge distillation"
```

## 4. Code Generation

```bash
# Python code
./ollama-cli.sh gpt "Write a Python function to calculate Fibonacci numbers"

./ollama-cli.sh gpt "Create a PyTorch neural network class for image classification"

# Data processing
./ollama-cli.sh gpt "Write code to preprocess images for a CNN"

# Analysis scripts
./ollama-cli.sh gpt "Create a script to visualize training loss curves"
```

## 5. File Input / Piping Content

You can use file contents as prompts using command substitution:

```bash
# Read file content as prompt
gpt "$(cat testfile.txt)"

# With a prefix instruction
gpt "Summarize this document: $(cat document.txt)"

# Process code files
gpt "Review this code: $(cat script.py)"

# Multiple files
for file in *.txt; do
    gpt "Analyze: $(cat "$file")" --no-embeddings
done

# Long documents
gpt "Extract key points from: $(cat long_document.txt)"
```

**Note**: Direct stdin piping (`gpt < file.txt`) is not currently supported. Use command substitution `$(cat file.txt)` instead.

**Workaround Examples**:
```bash
# Using command substitution (recommended)
gpt "$(cat file.txt)"

# With additional context
gpt "Translate to French: $(cat english.txt)"

# Process output from other commands
ls -la | gpt "Analyze these file permissions"
```

## 6. File Operations (Smart Command Detection)

The script can detect when you're asking for file operations and offer to execute them:

```bash
# File copying
./ollama-cli.sh gpt "copy my file.txt to backup/"
# ⚡ Detected shell command: [cp file.txt backup/]. Run it? (y/n):

# File search
./ollama-cli.sh gpt "find all .txt files in the current directory"
# ⚡ Detected shell command: [find . -name "*.txt"]. Run it? (y/n):

# Directory creation
./ollama-cli.sh gpt "create a new directory called projects"
# ⚡ Detected shell command: [mkdir projects]. Run it? (y/n):

# File compression
./ollama-cli.sh gpt "compress this folder to archive.tar.gz"
# ⚡ Detected shell command: [tar -czf archive.tar.gz folder/]. Run it? (y/n):

# Process management
./ollama-cli.sh gpt "show me running processes"
# ⚡ Detected shell command: [ps aux]. Run it? (y/n):
```

**Note**: The script will always ask for confirmation before executing any detected commands.

## 7. Help and Information

```bash
# Show comprehensive help
./ollama-cli.sh --help
./ollama-cli.sh -h

# Help shows:
# - Available model shortcuts
# - Feature list
# - Usage examples
# - Troubleshooting tips
```

## 8. Practical Workflows

### Quick Research (Fast Mode)
```bash
# Use --no-embeddings for speed when you don't need vector search
./ollama-cli.sh gpt "Summarize the concept of transfer learning" --no-embeddings

./ollama-cli.sh gpt "What is the difference between GANs and VAEs?" --no-embeddings
```

### Detailed Analysis (With Embeddings)
```bash
# Use default (with embeddings) for important queries you might want to search later
./ollama-cli.sh gpt "Explain the architecture of Vision Transformers"

./ollama-cli.sh gpt "How does attention mechanism work in transformers?"
```

### Code Review and Debugging
```bash
./ollama-cli.sh gpt "Review this neural network code: [paste your code]"

./ollama-cli.sh gpt "Why is my model overfitting? [describe your setup]"
```

## 9. Real Examples from Testing

These examples were successfully tested on December 21, 2025:

```bash
# ✅ Tested: Simple greeting
./ollama-cli.sh gpt "hello, can you hear me?" --no-embeddings
# Response: "Hello! I'm here and ready to help. What would you like to work on today?"

# ✅ Tested: Technical explanation
./ollama-cli.sh gpt "explain neural networks briefly"
# Response: Comprehensive explanation with tables and examples

# ✅ Tested: Quick query
./ollama-cli.sh gpt "hello world"
# Response: "Hello! 👋 How can I help you today?"
# Embeddings: ✅ Generated (768 dimensions)
```

## 10. Output Files

All conversations are automatically saved to `./outputs/`:

```bash
# View latest output
ls -lt outputs/ | head -5

# Read latest conversation
cat outputs/ollama_response_$(ls -t outputs/*.txt | head -1 | xargs basename | cut -d'_' -f3- | cut -d'.' -f1).txt

# Check embeddings in FAISS format
cat outputs/ollama_response_*_faiss.json | jq '.data[0].embedding | length'
# Should show: 768 (if embeddings were generated)
```

## 11. Model Selection

### Current Available Models
```bash
# Check what models you have
./ollama-cli.sh list

# Currently available:
# - gpt-oss:20b (13 GB) - Main language model ✅
# - nomic-embed-text:latest (274 MB) - Embedding model ✅
```

### Using Model Shortcuts
```bash
# These shortcuts work if the models are installed:
./ollama-cli.sh gem "quick question"      # Uses gemma model (if available)
./ollama-cli.sh llama "general question"  # Uses llama model (if available)
./ollama-cli.sh gpt "complex analysis"   # Uses gpt-oss:20b ✅
```

## 12. Performance Tips

```bash
# Fast mode (no embeddings) - ~1-2 seconds
./ollama-cli.sh gpt "quick question" --no-embeddings

# Full mode (with embeddings) - ~3-5 seconds
./ollama-cli.sh gpt "important question"

# For batch processing, use --no-embeddings
for question in "q1" "q2" "q3"; do
    ./ollama-cli.sh gpt "$question" --no-embeddings
done
```

## 13. Troubleshooting Commands

```bash
# Check if Ollama is running
curl -s http://localhost:11434/api/tags

# Restart Ollama (if you have restart-ollama.sh)
./restart-ollama.sh

# Test embedding model directly
curl -s http://localhost:11434/api/embeddings \
  -H 'Content-Type: application/json' \
  -d '{"model": "nomic-embed-text:latest", "prompt": "test"}' \
  | jq '.embedding | length'
# Should return: 768
```

## Common Use Cases

### Daily Development
```bash
# Quick code snippet
./ollama-cli.sh gpt "Python function to read CSV" --no-embeddings

# Debugging help
./ollama-cli.sh gpt "Why is my PyTorch model not training?" --no-embeddings
```

### Research & Learning
```bash
# Concept explanation (save for later search)
./ollama-cli.sh gpt "Explain the transformer architecture in detail"

# Comparison questions
./ollama-cli.sh gpt "Compare ResNet vs EfficientNet architectures"
```

### Project Planning
```bash
# Architecture design
./ollama-cli.sh gpt "Design a neural network for sentiment analysis"

# Implementation planning
./ollama-cli.sh gpt "Create a training pipeline for image classification"
```

---

**Note**: All examples assume you're in the `neuronshell` directory. If using from elsewhere, use full paths or set up aliases as described in the main README.

