#!/usr/bin/env bash
# Ollama-based CLI for local AI models
# Designer: Dang Hoang, AI Eng.

set -euo pipefail

# CONFIGURATION
DEFAULT_MODEL="llama3.2:latest"
EMBED_MODEL="nomic-embed-text:latest"
OUTPUT_DIR="./outputs"
mkdir -p "$OUTPUT_DIR"

# Function to get available models dynamically
get_available_models() {
    if command -v ollama >/dev/null 2>&1; then
        # Get models from ollama list command
        ollama list 2>/dev/null | awk 'NR>1 {print $1}' | grep -v '^$' || echo ""
    else
        echo ""
    fi
}

# Get available models
AVAILABLE_MODELS=($(get_available_models))

# Function to find model by partial name
find_model() {
    local search_term="$1"
    for model in "${AVAILABLE_MODELS[@]}"; do
        if [[ "$model" == *"$search_term"* ]]; then
            echo "$model"
            return 0
        fi
    done
    return 1
}

# Function to show usage
show_usage() {
    echo "🦙 Ollama CLI - Local AI Model Interface"
    echo "========================================"
    echo ""
    echo "Usage: $0 [MODEL] [OPTIONS] <prompt>"
    echo "       $0 <ollama-command> [args...]  # Run actual ollama commands"
    echo ""
    echo "📋 Model Shortcuts:"
    # Show dynamic model shortcuts
    GEM_MODEL=$(find_model "gemini")
    LLAMA_MODEL=$(find_model "llama")
    GPT_MODEL=$(find_model "gpt")
    
    if [[ -n "$GEM_MODEL" ]]; then
        echo "  gem     - Use $GEM_MODEL (fast)"
    else
        echo "  gem     - Use gemini-3-flash-preview (not found)"
    fi
    
    if [[ -n "$LLAMA_MODEL" ]]; then
        echo "  llama   - Use $LLAMA_MODEL (balanced)"
    else
        echo "  llama   - Use llama model (not found)"
    fi
    
    if [[ -n "$GPT_MODEL" ]]; then
        echo "  gpt     - Use $GPT_MODEL (powerful)"
    else
        echo "  gpt     - Use gpt model (not found)"
    fi
    echo ""
    echo "🎯 Features:"
    echo "  - Multiple local AI models (gemini, llama, gpt)"
    echo "  - Smart command detection (can execute shell commands)"
    echo "  - Comprehensive file operations and system commands support"
    echo "  - Advanced neural network and ML code generation"
    echo "  - Neural Architecture Search (NAS) and AutoML"
    echo "  - Model optimization (quantization, pruning, distillation)"
    echo "  - Specialized networks (GANs, VAEs, Transformers, GNNs)"
    echo "  - Advanced training (transfer learning, few-shot, continual)"
    echo "  - Model analysis and visualization tools"
    echo "  - Optional embedding generation"
    echo "  - Conversation history storage"
    echo ""
    echo "⚙️  Options:"
    echo "  --no-embeddings  - Skip embedding generation (faster)"
    echo "  -h, --help       - Show this help message"
    echo ""
    echo "📝 Full Model Names:"
    for model in "${AVAILABLE_MODELS[@]}"; do
        echo "  - $model"
    done
    echo ""
    echo "💡 Examples:"
    echo "  $0 'hello world'                    # Use default model (llama3.2:latest)"
    echo "  $0 gem 'quick question'             # Use gemini-3-flash-preview (fast)"
    echo "  $0 llama --no-embeddings 'question' # Skip embeddings for speed"
    echo "  $0 gpt 'complex analysis'           # Use gpt-oss:20b (powerful)"
    echo "  $0 gemini-3-flash-preview:latest 'full model name'    # Use full model name"
    echo ""
    echo "🛠️  Command Detection Examples:"
    echo "  $0 'zip my files'                   # Will detect and offer to run zip command"
    echo "  $0 'copy file.txt to backup/'       # Will detect and offer to run cp command"
    echo "  $0 'show system information'        # Will detect and offer to run uname command"
    echo "  $0 'list running processes'          # Will detect and offer to run ps command"
    echo ""
    echo "🎯 Model Selection Examples:"
    echo "  $0 gem 'hello world'                # Use gemini model"
    echo "  $0 llama 'hello world'              # Use llama model"
    echo "  $0 gpt 'hello world'                # Use gpt model"
    echo "  $0 gemini-3-flash-preview:latest 'hello world'        # Use specific model version"
    echo ""
    echo "🔧 Ollama Commands:"
    echo "  $0 list                             # Show available models"
    echo "  $0 serve                            # Start Ollama server"
    echo "  $0 pull llama3.2:latest             # Download a model"
    echo "  $0 ps                               # Show running models"
    echo ""
    echo "🧠 Basic Neural Network Examples:"
    echo "  $0 'create a CNN for image classification'"
    echo "  $0 'build a transformer model for NLP'"
    echo "  $0 'implement a GAN for image generation'"
    echo "  $0 'create a neural network with PyTorch'"
    echo "  $0 'build a TensorFlow model for regression'"
    echo "  $0 'implement transfer learning with Keras'"
    echo ""
    echo "🚀 Advanced Neural Network Examples:"
    echo "  $0 'implement neural architecture search (NAS)'"
    echo "  $0 'create a Vision Transformer (ViT) model'"
    echo "  $0 'build a Graph Neural Network (GNN)'"
    echo "  $0 'implement knowledge distillation'"
    echo "  $0 'create a diffusion model for image generation'"
    echo "  $0 'build a few-shot learning model'"
    echo "  $0 'implement continual learning'"
    echo "  $0 'create a VAE for anomaly detection'"
    echo "  $0 'build a BERT model from scratch'"
    echo "  $0 'implement model quantization'"
    echo "  $0 'create attention visualization tools'"
    echo "  $0 'build a meta-learning algorithm'"
    echo ""
    echo "🎯 Available Models:"
    if [[ ${#AVAILABLE_MODELS[@]} -eq 0 ]]; then
        echo "  No models found. Run 'ollama list' to check available models."
    else
        for model in "${AVAILABLE_MODELS[@]}"; do
            case "$model" in
                *"gemini"*)
                    echo "  $model - ⚡ Fast, lightweight - Quick questions, simple tasks"
                    ;;
                *"gpt"*)
                    echo "  $model - 🧠 Powerful, detailed - Complex analysis, detailed responses"
                    ;;
                *"llama"*)
                    echo "  $model - ⚖️  Balanced - General conversations, good all-around"
                    ;;
                *)
                    echo "  $model - 🤖 General purpose model"
                    ;;
            esac
        done
    fi
    echo ""
    echo "🔧 Alias Commands (from any directory):"
    echo "  gem <prompt>     - Fast responses (no embeddings)"
    echo "  llama <prompt>   - Balanced responses (no embeddings)"
    echo "  gpt <prompt>     - Powerful responses (no embeddings)"
    echo ""
    echo "📁 Output Files:"
    echo "  Text files:     ./outputs/ollama_response_TIMESTAMP.txt"
    echo "  Vector files:   ./outputs/ollama_response_TIMESTAMP_faiss.json"
    echo ""
    echo "🛠️  Troubleshooting:"
    echo "  restart-ollama  - Restart Ollama service"
    echo "  ollama list     - Show available models"
    echo "  ollama serve    - Start Ollama server"
}

# Parse arguments
if [[ $# -eq 0 ]] || [[ "$1" == "-h" ]] || [[ "$1" == "--help" ]]; then
    show_usage
    exit 0
fi

# Check if user wants to run actual ollama commands
if [[ "$1" == "list" ]] || [[ "$1" == "serve" ]] || [[ "$1" == "pull" ]] || [[ "$1" == "push" ]] || [[ "$1" == "rm" ]] || [[ "$1" == "run" ]] || [[ "$1" == "show" ]] || [[ "$1" == "ps" ]]; then
    # Pass through to actual ollama command
    ollama "$@"
    exit $?
fi

# Check for model shortcuts and flags
MODEL="$DEFAULT_MODEL"
GENERATE_EMBEDDINGS=true
PROMPT_ARGS=("$@")

# Handle model shortcuts and flags
if [[ $# -gt 1 ]]; then
    case "$1" in
        "gem"|"gemini")
            # Find gemini model dynamically
            GEM_MODEL=$(find_model "gemini")
            if [[ -n "$GEM_MODEL" ]]; then
                MODEL="$GEM_MODEL"
            else
                MODEL="gemini-3-flash-preview:latest"  # fallback
            fi
            PROMPT_ARGS=("${@:2}")
            ;;
        "llama")
            # Find llama model dynamically
            LLAMA_MODEL=$(find_model "llama")
            if [[ -n "$LLAMA_MODEL" ]]; then
                MODEL="$LLAMA_MODEL"
            else
                MODEL="llama3.2:latest"  # fallback
            fi
            PROMPT_ARGS=("${@:2}")
            ;;
        "gpt")
            # Find gpt model dynamically
            GPT_MODEL=$(find_model "gpt")
            if [[ -n "$GPT_MODEL" ]]; then
                MODEL="$GPT_MODEL"
            else
                MODEL="gpt-oss:20b"  # fallback
            fi
            PROMPT_ARGS=("${@:2}")
            ;;
        *)
            # Check if first argument is a full model name
            if [[ " ${AVAILABLE_MODELS[*]} " =~ " $1 " ]]; then
                MODEL="$1"
                PROMPT_ARGS=("${@:2}")
            fi
            ;;
    esac
fi

# Check for flags in remaining arguments
for arg in "${PROMPT_ARGS[@]}"; do
    if [[ "$arg" == "--no-embeddings" ]]; then
        GENERATE_EMBEDDINGS=false
        # Remove the flag from PROMPT_ARGS
        PROMPT_ARGS=($(printf '%s\n' "${PROMPT_ARGS[@]}" | grep -v '^--no-embeddings$'))
    elif [[ "$arg" == "-h" ]] || [[ "$arg" == "--help" ]]; then
        show_usage
        exit 0
    fi
done

# Join remaining arguments as prompt
PROMPT="${PROMPT_ARGS[*]}"
PROMPT_LOWER=$(echo "$PROMPT" | tr '[:upper:]' '[:lower:]')
PROMPT_CLEANED="${PROMPT_LOWER/#ollama: /}"

if [[ -z "$PROMPT_CLEANED" ]]; then
    echo "❌ Please provide a prompt."
    exit 1
fi

echo "🤖 Using model: $MODEL"
echo "📝 Prompt: $PROMPT_CLEANED"
echo ""

# Get response from Ollama
echo "🔄 Generating response..."
# Construct enhanced prompt with system message
ENHANCED_PROMPT="You are an advanced AI assistant with deep expertise in neural networks, machine learning, and AI model development. If the user asks to perform file operations, system administration, network operations, process management, or any shell commands, include a valid shell command in your response. For neural network and ML requests, provide comprehensive solutions including: Basic Neural Networks (CNNs, RNNs, LSTMs, GRUs, MLPs), Advanced Architectures (Transformers, BERT, GPT, Vision Transformers, ResNet, EfficientNet), Generative Models (GANs, VAEs, Diffusion Models, Autoencoders), Specialized Networks (Graph Neural Networks, Attention Mechanisms), Neural Architecture Search (Evolutionary algorithms, AutoML), Model Optimization (Quantization, pruning, knowledge distillation), Advanced Training (Transfer learning, few-shot learning, continual learning), Analysis Tools (Model interpretability, attention visualization), and Deployment (ONNX conversion, mobile deployment). Always include proper imports, data preprocessing, model architecture, training loops, evaluation metrics, and visualization code. User prompt: $PROMPT_CLEANED"

# Use jq to properly escape JSON to handle special characters in prompts
REQUEST=$(jq -n \
  --arg model "$MODEL" \
  --arg prompt "$ENHANCED_PROMPT" \
  '{
    model: $model,
    prompt: $prompt,
    stream: false
  }')

RESPONSE=$(curl -s http://localhost:11434/api/generate \
  -H 'Content-Type: application/json' \
  -d "$REQUEST")

# Check if Ollama is running
if [[ $? -ne 0 ]] || [[ -z "$RESPONSE" ]]; then
    echo "❌ Error: Could not connect to Ollama. Make sure it's running:"
    echo "   ollama serve"
    exit 1
fi

# Extract answer from response
ANSWER=$(echo "$RESPONSE" | jq -r '.response // empty')

if [[ -z "$ANSWER" ]] || [[ "$ANSWER" == "null" ]]; then
    echo "❌ Error: No response from model. Check if model '$MODEL' is available:"
    echo "   ollama list"
    echo "Debug - Raw response:"
    echo "$RESPONSE" | jq .
    exit 1
fi

echo -e "🦙: $ANSWER"
echo ""

# Try to extract a shell command from the response (only standalone commands, not code blocks)
COMMAND=$(echo "$ANSWER" | grep -Eo '^[[:space:]]*(zip|tar|gzip|unzip|cp|mv|rm|mkdir|rmdir|ls|pwd|cd|find|grep|sort|head|tail|cat|echo|touch|chmod|chown|ln|du|df|ps|kill|top|htop|curl|wget|ping|ssh|scp|git|npm|pip|pip3|conda|docker|make|sed|awk|cut|paste|tr|who|whoami|id|groups|su|sudo|passwd|uname|hostname|date|cal|uptime|free|iostat|netstat|ss|lsof|mount|umount|fdisk|parted|dd|rsync|sftp|telnet|nc|nmap|traceroute|dig|nslookup|systemctl|service|journalctl|dmesg|lspci|lsusb|lsblk|mkfs|fsck|chroot|crontab|at|sleep|wait|nohup|screen|tmux|less|more|vim|nano|emacs|diff|patch|gunzip|bzip2|xz|7z|unrar|zipinfo|file|which|whereis|locate|updatedb|man|info|help|alias|export|env|set|unset|history|jobs|fg|bg|disown|timeout|watch|seq|yes|factor|bc|dc|expr|test|read|printf|tac|rev|join|comm|cmp|uniq|wc|fold|fmt|pr|column|expand|unexpand|nl|od|hexdump|xxd|base64|md5sum|sha1sum|sha256sum|csum|cksum|sum|split|csplit|shuf|uuidgen|mktemp|tempfile|dirname|basename|realpath|readlink|stat|type|hash|command|builtin|ulimit|umask|pushd|popd|dirs|tree|exa|bat|fd|ripgrep|ag|pt|ack|rg|fzf|skim|peco|percol|selecta|fzy|pick|choose|fselect|mlocate|plocate|egrep|fgrep|python|python3|jupyter|jupyterlab|tensorboard|mlflow|wandb|onnx|tflite|coreml|transformers|huggingface|numpy|pandas|matplotlib|seaborn|plotly|opencv|cv2|pillow|PIL|scipy|scikit|xgboost|lightgbm|catboost|fastai|pytorch-lightning|torchvision|torchaudio|torchtext|datasets|accelerate|deepspeed|fairseq|detectron2|mmcv|mmdet|mmseg|mmcls|mmpose|mmtrack|mmocr|mmgen|mmf|mmfewshot|mmrazor|mmdeploy|mmcv-full|mmdet-full|mmseg-full|mmcls-full|mmpose-full|mmtrack-full|mmocr-full|mmgen-full|mmf-full|mmfewshot-full|mmrazor-full|mmdeploy-full|tensorrt|onnxruntime|openvino|ncnn|mace|paddlepaddle|mindspore|mxnet|caffe|caffe2|theano|chainer|cntk|keras-tuner|optuna|hyperopt|ray-tune|neural-compressor|distiller|torch-pruning|torch-quantization|torch-fx|torch-script|torch-jit|torch-onnx|torch-tensorrt|torch-mobile|torch-android|torch-ios|torch-cpp|torch-cuda|torch-rocm|torch-xla|torch-distributed|torch-parallel|torch-ddp|torch-fsdp|torch-sharded|torch-zero|torch-fairscale|torch-deepspeed|torch-apex|torch-amp|torch-gradscaler|torch-autocast|torch-compile|torch-fx|torch-trace|torch-profiler|torch-benchmark|torch-test|torch-lint|torch-format|torch-doc|torch-tutorial|torch-example|torch-demo|torch-playground|torch-lab|torch-studio|torch-notebook|torch-kernel|torch-op|torch-function|torch-module|torch-layer|torch-block|torch-unit|torch-component|torch-element|torch-part|torch-piece|torch-bit|torch-chunk|torch-slice|torch-segment|torch-section|torch-division|torch-portion|torch-fraction|torch-percentage|torch-ratio|torch-proportion|torch-scale|torch-factor|torch-multiplier|torch-divisor|torch-quotient|torch-remainder|torch-modulo|torch-floor|torch-ceil|torch-round|torch-trunc|torch-abs|torch-sign|torch-sqrt|torch-exp|torch-log|torch-sin|torch-cos|torch-tan|torch-asin|torch-acos|torch-atan|torch-sinh|torch-cosh|torch-tanh|torch-asinh|torch-acosh|torch-atanh|torch-atan2|torch-hypot|torch-pow|torch-fmod|torch-remainder|torch-copysign|torch-nextafter|torch-frexp|torch-ldexp|torch-maximum|torch-minimum|torch-clamp|torch-clip|torch-where|torch-masked_select|torch-index_select|torch-gather|torch-scatter|torch-scatter_add|torch-scatter_mul|torch-scatter_div|torch-scatter_max|torch-scatter_min|torch-scatter_mean|torch-scatter_std|torch-scatter_var|torch-scatter_sum|torch-scatter_prod|torch-scatter_logsumexp|torch-scatter_log_softmax|torch-scatter_softmax|torch-scatter_log|torch-scatter_exp|torch-scatter_sqrt|torch-scatter_rsqrt|torch-scatter_sin|torch-scatter_cos|torch-scatter_tan|torch-scatter_asin|torch-scatter_acos|torch-scatter_atan|torch-scatter_sinh|torch-scatter_cosh|torch-scatter_tanh|torch-scatter_asinh|torch-scatter_acosh|torch-scatter_atanh|torch-scatter_atan2|torch-scatter_hypot|torch-scatter_pow|torch-scatter_fmod|torch-scatter_remainder|torch-scatter_copysign|torch-scatter_nextafter|torch-scatter_frexp|torch-scatter_ldexp|torch-scatter_maximum|torch-scatter_minimum|torch-scatter_clamp|torch-scatter_clip|torch-scatter_where)[[:space:]]+.*' || echo "")

if [[ -n "$COMMAND" ]]; then
  echo
  read -rp "⚡ Detected shell command: [$COMMAND]. Run it? (y/n): " CONFIRM
  if [[ "$CONFIRM" =~ ^[Yy]$ ]]; then
    echo "🚀 Running: $COMMAND"
    # Check if command exists, provide helpful alternatives
    CMD_NAME=$(echo "$COMMAND" | awk '{print $1}')
    if ! command -v "$CMD_NAME" >/dev/null 2>&1; then
      # Try to find alternatives
      if [[ "$CMD_NAME" == "pip" ]]; then
        if command -v pip3 >/dev/null 2>&1; then
          echo "⚠️  'pip' not found. Using 'pip3' instead..."
          COMMAND=$(echo "$COMMAND" | sed "s/^pip /pip3 /")
        elif command -v python3 >/dev/null 2>&1; then
          echo "⚠️  'pip' not found. Using 'python3 -m pip' instead..."
          COMMAND=$(echo "$COMMAND" | sed "s/^pip /python3 -m pip /")
        else
          echo "❌ Error: 'pip' command not found and no alternatives available."
          echo "   Install pip or use: python3 -m pip install <package>"
          exit 1
        fi
      else
        echo "❌ Error: Command '$CMD_NAME' not found."
        echo "   Please install it or use the full path."
        exit 1
      fi
    fi
    eval "$COMMAND"
  else
    echo "✅ Skipped command execution."
  fi
fi

echo ""

# Generate embeddings using local nomic-embed-text model (if enabled)
if [[ "$GENERATE_EMBEDDINGS" == "true" ]]; then
    
    # Get embedding for prompt
    PROMPT_EMBEDDING_RESPONSE=$(curl -s http://localhost:11434/api/embeddings \
      -H 'Content-Type: application/json' \
      -d "{
        \"model\": \"$EMBED_MODEL\",
        \"prompt\": \"$PROMPT_CLEANED\"
      }")
    
    PROMPT_EMBEDDING=$(echo "$PROMPT_EMBEDDING_RESPONSE" | jq -c '.embedding // empty')
    
    # Get embedding for answer
    ANSWER_EMBEDDING_RESPONSE=$(curl -s http://localhost:11434/api/embeddings \
      -H 'Content-Type: application/json' \
      -d "{
        \"model\": \"$EMBED_MODEL\",
        \"prompt\": \"$ANSWER\"
      }")
    
    ANSWER_EMBEDDING=$(echo "$ANSWER_EMBEDDING_RESPONSE" | jq -c '.embedding // empty')
    
    # Check if embeddings were generated successfully
    if [[ -z "$PROMPT_EMBEDDING" ]] || [[ -z "$ANSWER_EMBEDDING" ]]; then
        PROMPT_EMBEDDING="null"
        ANSWER_EMBEDDING="null"
    fi
else
    PROMPT_EMBEDDING="null"
    ANSWER_EMBEDDING="null"
fi

# Save everything to a timestamped file
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
OUTPUT_FILE="${OUTPUT_DIR}/ollama_response_${TIMESTAMP}.txt"

{
    echo "Model: $MODEL"
    echo "Prompt: $PROMPT_CLEANED"
    echo ""
    echo "Answer:"
    echo "$ANSWER"
    echo ""
    echo "Prompt Embedding (Ollama - $EMBED_MODEL):"
    echo "$PROMPT_EMBEDDING"
    echo ""
    echo "Answer Embedding (Ollama - $EMBED_MODEL):"
    echo "$ANSWER_EMBEDDING"
} > "$OUTPUT_FILE"

# Save embeddings to FAISS-compatible JSON
FAISS_OUTPUT_FILE="${OUTPUT_DIR}/ollama_response_${TIMESTAMP}_faiss.json"

jq -n --arg model "$MODEL" \
      --arg prompt_id "prompt" \
      --arg prompt_text "$PROMPT_CLEANED" \
      --argjson prompt_embedding "$PROMPT_EMBEDDING" \
      --arg answer_id "answer" \
      --arg answer_text "$ANSWER" \
      --argjson answer_embedding "$ANSWER_EMBEDDING" \
      '{
        model: $model,
        timestamp: now | strftime("%Y-%m-%d_%H-%M-%S"),
        data: [
          {
            id: $prompt_id,
            text: $prompt_text,
            embedding: $prompt_embedding
          },
          {
            id: $answer_id,
            text: $answer_text,
            embedding: $answer_embedding
          }
        ]
      }' > "$FAISS_OUTPUT_FILE"
