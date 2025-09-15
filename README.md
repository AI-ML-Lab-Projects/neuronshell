# Neuronshell - Multi-AI CLI Toolkit

A comprehensive command-line interface toolkit for interacting with multiple AI models, both local and cloud-based, with automatic conversation storage and vector embedding generation.

**Designer:** Dang Hoang, AI Eng.

## 🚀 Quick Start

### Prerequisites
- **Ollama** (for local models) - Native macOS app
- **API Keys** (for cloud models):
  - `OPENAI_API_KEY` for OpenAI GPT models
  - `GEM_API_KEY` for Google Gemini models
- **Dependencies**: `curl`, `jq`
- **Shell**: Bash or Zsh (macOS default)

### Installation
1. Clone or download this repository
2. Make scripts executable: `chmod +x *.sh`
3. Set up your API keys in your shell environment
4. Start Ollama: `ollama serve`

### Script Permissions
All scripts are executable and ready to use:
```bash
# Check script permissions
ls -la *.sh

# Make scripts executable (if needed)
chmod +x *.sh
```

## 📁 Project Structure

```
neuronshell/
├── ai-cli.sh          # OpenAI GPT-4o CLI interface
├── gem-cli.sh         # Google Gemini 2.0 Flash Lite CLI interface
├── ollama-cli.sh      # Local Ollama models CLI interface
├── restart-ollama.sh  # Ollama service restart utility
├── outputs/           # Conversation storage directory
└── README.md          # This documentation file
```

## 🔧 Shell Scripts Overview

### `ai-cli.sh` - OpenAI GPT-4o Interface
- **Purpose**: Interact with OpenAI's GPT-4o model
- **Features**: Smart command detection, comprehensive file operations, advanced neural network code generation, automatic embeddings, conversation storage
- **Advanced NN**: Neural Architecture Search (NAS), model optimization, specialized networks (GANs, VAEs, Transformers, GNNs), advanced training techniques
- **Requirements**: `OPENAI_API_KEY` environment variable
- **Usage**: `ai "your prompt"` or `./ai-cli.sh "your prompt"`

### `gem-cli.sh` - Google Gemini Interface  
- **Purpose**: Interact with Google's Gemini 2.0 Flash Lite model
- **Features**: Fast responses, automatic embeddings, conversation storage
- **Requirements**: `GEM_API_KEY` and `OPENAI_API_KEY` environment variables
- **Usage**: `gemini "your prompt"` or `./gem-cli.sh "your prompt"`

### `ollama-cli.sh` - Local AI Models Interface
- **Purpose**: Interact with local Ollama models (gemma3, llama3.2, gpt-oss)
- **Features**: Multiple model support, smart command detection, advanced neural network code generation, optional embeddings, conversation storage
- **Advanced NN**: Neural Architecture Search (NAS), model optimization, specialized networks (GANs, VAEs, Transformers, GNNs), advanced training techniques
- **Requirements**: Ollama app installed and running
- **Usage**: `gem/llama/gpt "your prompt"` or `./ollama-cli.sh [model] [options] "prompt"`

### `restart-ollama.sh` - Ollama Service Utility
- **Purpose**: Properly restart Ollama service with health checks
- **Features**: Process management, connection testing, model verification
- **Requirements**: Ollama app installed
- **Usage**: `restart-ollama` or `./restart-ollama.sh`

## 📋 Available Commands

### Local AI Models (Ollama)

#### Quick Commands (Aliases)
These commands work from any directory and skip embeddings for speed:

```bash
gem hello          # Fast responses using gemma3:270m (291 MB)
llama hello        # Balanced responses using llama3.2:latest (2.0 GB)
gpt hello          # Powerful responses using gpt-oss:20b (13 GB)

# Help commands
gem -h             # Show help for Ollama CLI
llama --help       # Show help for Ollama CLI
gpt -h             # Show help for Ollama CLI
```

#### General Ollama Command
The `ollama` command provides full features including embeddings and command detection:

```bash
ollama "your question here"                    # Use default model with full features
ollama gemma "your question here"              # Use gemma model with full features
ollama llama "your question here"               # Use llama model with full features
ollama gpt "your question here"                # Use gpt model with full features
ollama gemma --no-embeddings "your question here" # Use gemma model without embeddings

# Ollama Management Commands (pass-through to actual ollama)
ollama list                                     # Show available models
ollama serve                                    # Start Ollama server
ollama pull llama3.2:latest                     # Download a model
ollama ps                                       # Show running models

# Help
ollama -h          # Show help for Ollama CLI
ollama --help      # Show help for Ollama CLI
```

**Features:**
- Uses local Ollama models (gemma, llama, gpt)
- Smart command detection (can execute shell commands)
- Comprehensive file operations and system commands support
- Optional embedding generation
- Conversation history storage

#### Full Script Commands
```bash
./ollama-cli.sh [MODEL] [--no-embeddings] <prompt>
```

**Examples:**
```bash
# Fast model without embeddings
./ollama-cli.sh gem --no-embeddings "quick question"

# Balanced model with embeddings
./ollama-cli.sh llama "general question"

# Powerful model for complex tasks
./ollama-cli.sh gpt "complex analysis"

# Use full model names
./ollama-cli.sh gemma3:270m "question"
./ollama-cli.sh llama3.2:latest "question"
./ollama-cli.sh gpt-oss:20b "question"
```

### Cloud AI Models

#### OpenAI GPT-4o
```bash
ai "your question here"
# or
./ai-cli.sh "your question here"

# Help
ai -h              # Show help for OpenAI CLI
./ai-cli.sh --help # Show help for OpenAI CLI
```

**Features:**
- Uses GPT-4o model
- Smart command detection (can execute shell commands)
- Comprehensive file operations support (zip, tar, cp, mv, rm, mkdir, find, grep, etc.)
- System commands support (ps, kill, curl, wget, git, docker, etc.)
- Automatic embedding generation
- Conversation history storage

#### Google Gemini 2.0 Flash Lite
```bash
gemini "your question here"
# or
./gem-cli.sh "your question here"

# Help
gemini -h          # Show help for Gemini CLI
./gem-cli.sh --help # Show help for Gemini CLI
```

**Features:**
- Uses Gemini 2.0 Flash Lite model
- Automatic embedding generation
- Conversation history storage

## 🎯 Model Selection Guide

### Local Models (Ollama)

| Model | Size | Speed | Best For |
|-------|------|-------|----------|
| `gemma3:270m` | 291 MB | ⚡ Fast | Quick questions, simple tasks |
| `llama3.2:latest` | 2.0 GB | ⚖️ Balanced | General conversations, good all-around |
| `gpt-oss:20b` | 13 GB | 🐌 Slower | Complex analysis, detailed responses |

### Cloud Models

| Model | Provider | Best For |
|-------|----------|----------|
| GPT-4o | OpenAI | Advanced reasoning, code generation |
| Gemini 2.0 Flash Lite | Google | Fast responses, general queries |

## 📁 Output Files

All conversations are automatically saved to the `./outputs/` directory:

### Directory Structure
```
outputs/
├── openai_response_TIMESTAMP.txt      # OpenAI conversations
├── openai_response_TIMESTAMP_faiss.json
├── gemini_response_TIMESTAMP.txt      # Gemini conversations  
├── gemini_response_TIMESTAMP_faiss.json
├── ollama_response_TIMESTAMP.txt      # Local Ollama conversations
└── ollama_response_TIMESTAMP_faiss.json
```

### Text Files
- **Format**: `{model}_response_{timestamp}.txt`
- **Content**: Full conversation with prompts, answers, and embeddings
- **Example**: `ollama_response_2025-09-01_13-12-06.txt`

### Vector Database Files
- **Format**: `{model}_response_{timestamp}_faiss.json`
- **Content**: FAISS-compatible JSON for semantic search
- **Example**: `ollama_response_2025-09-01_13-12-06_faiss.json`

## 🔧 Configuration

### Environment Variables
```bash
export OPENAI_API_KEY="your-openai-api-key"
export GEM_API_KEY="your-gemini-api-key"
```

### Aliases Setup
The following aliases are automatically configured:
```bash
# Local AI Models (Ollama) - Fast commands without embeddings
alias gem='cd /Users/admin/neuronshell && ./ollama-cli.sh gem --no-embeddings'
alias llama='cd /Users/admin/neuronshell && ./ollama-cli.sh llama --no-embeddings'
alias gpt='cd /Users/admin/neuronshell && ./ollama-cli.sh gpt --no-embeddings'

# General AI Commands - With embeddings and full features
alias ollama='cd /Users/admin/neuronshell && ./ollama-cli.sh'
alias ai='cd /Users/admin/neuronshell && ./ai-cli.sh'
alias gemini='cd /Users/admin/neuronshell && ./gem-cli.sh'

# Utility Commands
alias restart-ollama='cd /Users/admin/neuronshell && ./restart-ollama.sh'
```

## 🐳 Ollama Setup

### Local AI Deployment
Ollama is installed as a native macOS app. No Docker setup needed.

```bash
# Start Ollama (if not already running)
ollama serve

# Or use the restart utility
restart-ollama

# Check available models
ollama list
```

## 📊 Features Comparison

| Feature | Local Models | OpenAI | Gemini |
|---------|-------------|--------|--------|
| **Speed** | Variable | Fast | Fast |
| **Cost** | Free | Paid | Paid |
| **Privacy** | Complete | Cloud | Cloud |
| **Offline** | Yes | No | No |
| **Embeddings** | Optional | Yes | Yes |
| **Command Execution** | Yes (Comprehensive) | Yes (Comprehensive) | No |
| **Advanced NN Code** | Yes (Full Suite) | Yes (Full Suite) | No |
| **Neural Architecture Search** | Yes | Yes | No |
| **Model Optimization** | Yes | Yes | No |
| **Specialized Networks** | Yes (GANs, VAEs, Transformers, GNNs) | Yes (GANs, VAEs, Transformers, GNNs) | No |
| **Advanced Training** | Yes (Transfer, Few-shot, Continual) | Yes (Transfer, Few-shot, Continual) | No |

## 🧹 Project Cleanup

The project has been streamlined to focus on essential functionality:

- ✅ **Removed**: `ollama-ai/` Docker directory (not needed with native Ollama app)
- ✅ **Kept**: All essential CLI scripts and utilities
- ✅ **Optimized**: Clean project structure for better maintainability

## 🛠️ Troubleshooting

### Common Issues

#### Ollama Connection Error
```bash
# Quick restart (recommended)
restart-ollama

# Manual restart
ps aux | grep ollama
pkill -f "ollama serve"
ollama serve &

# Test connection
curl -s http://localhost:11434/api/tags
```

#### Model Loading Error
```bash
# Refresh models
ollama pull gemma3:270m
ollama pull llama3.2:latest
ollama pull gpt-oss:20b
```

#### API Key Issues
```bash
# Check environment variables
echo $OPENAI_API_KEY
echo $GEM_API_KEY

# Reload shell configuration
source ~/.zshrc
```

### Performance Tips

1. **Use `--no-embeddings`** for faster responses
2. **Choose appropriate models** based on task complexity
3. **Use local models** for privacy-sensitive queries
4. **Use cloud models** for complex reasoning tasks

## 🔍 Advanced Usage

### Custom Model Selection
```bash
# Use specific model with custom settings
./ollama-cli.sh gemma3:270m --no-embeddings "question"

# Generate embeddings for vector search
./ollama-cli.sh llama "question"  # embeddings enabled by default
```

### Batch Processing
```bash
# Process multiple questions
for question in "hello" "how are you" "what is AI"; do
    gem "$question"
done
```

### Integration with Other Tools
```bash
# Use in scripts
result=$(gem "what is 2+2")
echo "AI says: $result"

# Pipe output
gem "explain quantum computing" | grep -i "quantum"
```

## 🛠️ Comprehensive Command Support

Both `ai-cli.sh` and `ollama-cli.sh` now support smart detection and execution of a wide range of shell commands:

### File Operations
- **Archive**: `zip`, `tar`, `gzip`, `unzip`
- **File Management**: `cp`, `mv`, `rm`, `mkdir`, `rmdir`, `touch`, `ln`
- **File Viewing**: `cat`, `head`, `tail`, `echo`
- **Permissions**: `chmod`, `chown`
- **Disk Usage**: `du`, `df`

### System Commands
- **Directory Navigation**: `ls`, `pwd`, `cd`
- **File Search**: `find`, `grep`
- **Text Processing**: `sort`, `sed`, `awk`, `cut`, `paste`, `tr`
- **Process Management**: `ps`, `kill`, `top`, `htop`

### Network & Development
- **Network**: `curl`, `wget`, `ping`, `ssh`, `scp`
- **Version Control**: `git`
- **Package Management**: `npm`, `pip`, `pip3`, `conda`
- **Containers**: `docker`
- **Build Tools**: `make`

### Machine Learning & AI Tools
- **Core Frameworks**: `python`, `python3`, `tensorflow`, `torch`, `pytorch`, `keras`, `sklearn`, `scikit-learn`
- **Development Tools**: `jupyter`, `jupyterlab`, `tensorboard`, `mlflow`, `wandb`
- **Model Formats**: `onnx`, `tflite`, `coreml`, `transformers`, `huggingface`
- **Data Science**: `numpy`, `pandas`, `matplotlib`, `seaborn`, `plotly`, `opencv`, `cv2`, `pillow`, `PIL`, `scipy`, `scikit`
- **Advanced ML**: `xgboost`, `lightgbm`, `catboost`, `fastai`, `pytorch-lightning`
- **Optimization Tools**: `tensorrt`, `onnxruntime`, `openvino`, `ncnn`, `mace`, `neural-compressor`, `distiller`
- **PyTorch Advanced**: `torch-pruning`, `torch-quantization`, `torch-fx`, `torch-script`, `torch-jit`, `torch-onnx`, `torch-tensorrt`, `torch-mobile`, `torch-distributed`, `torch-parallel`, `torch-ddp`, `torch-fsdp`, `torch-profiler`, `torch-benchmark`, `torch-compile`

### Usage Examples
```bash
# OpenAI GPT-4o (Cloud)
ai "copy my file.txt to backup/"           # Detects: cp file.txt backup/
ai "find all .txt files"                   # Detects: find . -name "*.txt"
ai "create a new directory called projects" # Detects: mkdir projects
ai "compress this folder to archive.tar.gz" # Detects: tar -czf archive.tar.gz folder/
ai "show me running processes"             # Detects: ps aux
ai "download a file from example.com"      # Detects: curl -O example.com/file
ai "git commit my changes"                 # Detects: git commit -m "message"

# Local Ollama Models (Privacy-focused)
ollama "copy my file.txt to backup/"       # Detects: cp file.txt backup/
ollama gemma "find all .txt files"         # Detects: find . -name "*.txt"
ollama llama "create a new directory called projects" # Detects: mkdir projects
ollama gpt "compress this folder to archive.tar.gz" # Detects: tar -czf archive.tar.gz folder/
ollama "show me running processes"          # Detects: ps aux
ollama "download a file from example.com"  # Detects: curl -O example.com/file
ollama "git commit my changes"             # Detects: git commit -m "message"

# Fast Ollama Commands (No embeddings)
gem "copy my file.txt to backup/"          # Detects: cp file.txt backup/
llama "find all .txt files"                # Detects: find . -name "*.txt"
gpt "create a new directory called projects" # Detects: mkdir projects

# Machine Learning & AI Commands
ai "install tensorflow"                    # Detects: pip install tensorflow
ai "run jupyter notebook"                  # Detects: jupyter notebook
ai "start tensorboard"                      # Detects: tensorboard --logdir=logs
ollama "install pytorch"                   # Detects: pip install torch
ollama "convert model to onnx"             # Detects: python -m onnx.export
ollama "optimize model with tensorrt"      # Detects: tensorrt-convert
```

**Safety Features:**
- All commands require user confirmation before execution
- Interactive prompt: "⚡ Detected shell command: [command]. Run it? (y/n):"
- No automatic execution without explicit user approval

## 🧠 Advanced Neural Network Capabilities

Both `ai-cli.sh` and `ollama-cli.sh` now provide comprehensive neural network development capabilities:

### 🚀 Advanced Neural Network Features
- **Neural Architecture Search (NAS)**: Evolutionary algorithms, AutoML, automated architecture discovery
- **Model Optimization**: Quantization, pruning, knowledge distillation, compression
- **Specialized Networks**: GANs, VAEs, Transformers, Graph Neural Networks, Attention mechanisms
- **Advanced Training**: Transfer learning, few-shot learning, continual learning, meta-learning
- **Analysis Tools**: Model interpretability, attention visualization, gradient analysis
- **Deployment**: ONNX conversion, TensorRT optimization, mobile deployment

### 🧬 Neural Network Examples

#### Basic Neural Networks
```bash
# Cloud AI (OpenAI GPT-4o)
ai "create a CNN for image classification"
ai "build a transformer model for NLP"
ai "implement a GAN for image generation"
ai "create a neural network with PyTorch"
ai "build a TensorFlow model for regression"
ai "implement transfer learning with Keras"

# Local AI (Ollama Models)
ollama "create a CNN for image classification"
ollama "build a transformer model for NLP"
ollama "implement a GAN for image generation"
ollama "create a neural network with PyTorch"
ollama "build a TensorFlow model for regression"
ollama "implement transfer learning with Keras"
```

#### Advanced Neural Networks
```bash
# Cloud AI (OpenAI GPT-4o)
ai "implement neural architecture search (NAS)"
ai "create a Vision Transformer (ViT) model"
ai "build a Graph Neural Network (GNN)"
ai "implement knowledge distillation"
ai "create a diffusion model for image generation"
ai "build a few-shot learning model"
ai "implement continual learning"
ai "create a VAE for anomaly detection"
ai "build a BERT model from scratch"
ai "implement model quantization"
ai "create attention visualization tools"
ai "build a meta-learning algorithm"

# Local AI (Ollama Models)
ollama "implement neural architecture search (NAS)"
ollama "create a Vision Transformer (ViT) model"
ollama "build a Graph Neural Network (GNN)"
ollama "implement knowledge distillation"
ollama "create a diffusion model for image generation"
ollama "build a few-shot learning model"
ollama "implement continual learning"
ollama "create a VAE for anomaly detection"
ollama "build a BERT model from scratch"
ollama "implement model quantization"
ollama "create attention visualization tools"
ollama "build a meta-learning algorithm"
```

### 🔧 Supported ML Frameworks & Tools
- **Core Frameworks**: TensorFlow, PyTorch, Keras, scikit-learn
- **Advanced Tools**: TensorRT, ONNX Runtime, OpenVINO, NCNN, MACE
- **Optimization**: Neural Compressor, Distiller, Torch Pruning, Torch Quantization
- **Development**: Jupyter, TensorBoard, MLflow, Wandb, Hugging Face Transformers
- **Deployment**: ONNX, TensorRT, Torch Mobile, CoreML, TensorFlow Lite

### 💡 Generated Code Quality
- **Complete Solutions**: Proper imports, data preprocessing, model architecture, training loops, evaluation metrics
- **Production Ready**: Error handling, logging, visualization, deployment considerations
- **Best Practices**: Modern ML techniques, optimization strategies, performance considerations
- **Documentation**: Comprehensive comments and explanations

## 📈 Use Cases

### Development
- Code generation and debugging
- Documentation generation
- Technical question answering
- **AI/ML Development**: Neural network architecture design, model optimization, advanced training techniques

### Research
- Literature analysis
- Data interpretation
- Hypothesis generation
- **AI Research**: Neural Architecture Search, model interpretability, advanced ML algorithms

### Personal Assistant
- Quick information lookup
- Task planning
- Creative writing

### Education
- Concept explanation
- Problem solving
- Learning assistance
- **AI Education**: Neural network tutorials, ML framework guidance, advanced AI concepts


