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
    GEM_MODEL=$(find_model "gemma")
    LLAMA_MODEL=$(find_model "llama")
    GPT_MODEL=$(find_model "gpt")
    
    if [[ -n "$GEM_MODEL" ]]; then
        echo "  gem     - Use $GEM_MODEL (fast)"
    else
        echo "  gem     - Use gemma model (not found)"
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
    echo "  - Multiple local AI models (gemma, llama, gpt)"
    echo "  - Smart command detection (can execute shell commands)"
    echo "  - Comprehensive file operations and system commands support"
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
    echo "  $0 gem 'quick question'             # Use gemma3:270m (fast)"
    echo "  $0 llama --no-embeddings 'question' # Skip embeddings for speed"
    echo "  $0 gpt 'complex analysis'           # Use gpt-oss:20b (powerful)"
    echo "  $0 gemma3:270m 'full model name'    # Use full model name"
    echo ""
    echo "🛠️  Command Detection Examples:"
    echo "  $0 'zip my files'                   # Will detect and offer to run zip command"
    echo "  $0 'copy file.txt to backup/'       # Will detect and offer to run cp command"
    echo "  $0 'show system information'        # Will detect and offer to run uname command"
    echo "  $0 'list running processes'          # Will detect and offer to run ps command"
    echo ""
    echo "🎯 Model Selection Examples:"
    echo "  $0 gemma 'hello world'              # Use gemma model"
    echo "  $0 llama 'hello world'              # Use llama model"
    echo "  $0 gpt 'hello world'                # Use gpt model"
    echo "  $0 gemma3:270m 'hello world'        # Use specific model version"
    echo ""
    echo "🔧 Ollama Commands:"
    echo "  $0 list                             # Show available models"
    echo "  $0 serve                            # Start Ollama server"
    echo "  $0 pull llama3.2:latest             # Download a model"
    echo "  $0 ps                               # Show running models"
    echo ""
    echo "🎯 Available Models:"
    if [[ ${#AVAILABLE_MODELS[@]} -eq 0 ]]; then
        echo "  No models found. Run 'ollama list' to check available models."
    else
        for model in "${AVAILABLE_MODELS[@]}"; do
            case "$model" in
                *"gemma"*)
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
        "gem"|"gemma")
            # Find gemma model dynamically
            GEM_MODEL=$(find_model "gemma")
            if [[ -n "$GEM_MODEL" ]]; then
                MODEL="$GEM_MODEL"
            else
                MODEL="gemma3:270m"  # fallback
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
ENHANCED_PROMPT="You are a helpful assistant. If the user asks to perform file operations, system administration, network operations, process management, or any shell commands, include a valid shell command in your response. Otherwise, respond normally. User prompt: $PROMPT_CLEANED"

RESPONSE=$(curl -s http://localhost:11434/api/generate \
  -H 'Content-Type: application/json' \
  -d "{
    \"model\": \"$MODEL\",
    \"prompt\": \"$ENHANCED_PROMPT\",
    \"stream\": false
  }")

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

# Try to extract a shell command from the response
COMMAND=$(echo "$ANSWER" | grep -Eo '^(zip|tar|gzip|unzip|cp|mv|rm|mkdir|rmdir|ls|pwd|cd|find|grep|sort|head|tail|cat|echo|touch|chmod|chown|ln|du|df|ps|kill|top|htop|curl|wget|ping|ssh|scp|git|npm|pip|docker|make|sed|awk|cut|paste|tr|who|whoami|id|groups|su|sudo|passwd|uname|hostname|date|cal|uptime|free|iostat|netstat|ss|lsof|mount|umount|fdisk|parted|dd|rsync|sftp|telnet|nc|nmap|traceroute|dig|nslookup|systemctl|service|journalctl|dmesg|lspci|lsusb|lsblk|mkfs|fsck|chroot|crontab|at|sleep|wait|nohup|screen|tmux|less|more|vim|nano|emacs|diff|patch|gunzip|bzip2|xz|7z|unrar|zipinfo|file|which|whereis|locate|updatedb|man|info|help|alias|export|env|set|unset|history|jobs|fg|bg|disown|timeout|watch|seq|yes|factor|bc|dc|expr|test|read|printf|tac|rev|join|comm|cmp|uniq|wc|fold|fmt|pr|column|expand|unexpand|nl|od|hexdump|xxd|base64|md5sum|sha1sum|sha256sum|csum|cksum|sum|split|csplit|shuf|uuidgen|mktemp|tempfile|dirname|basename|realpath|readlink|stat|type|hash|command|builtin|ulimit|umask|pushd|popd|dirs|tree|exa|bat|fd|ripgrep|ag|pt|ack|rg|fzf|skim|peco|percol|selecta|fzy|pick|choose|fselect|mlocate|plocate|egrep|fgrep) .*' || echo "")

if [[ -n "$COMMAND" ]]; then
  echo
  read -rp "⚡ Detected shell command: [$COMMAND]. Run it? (y/n): " CONFIRM
  if [[ "$CONFIRM" =~ ^[Yy]$ ]]; then
    echo "🚀 Running: $COMMAND"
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
