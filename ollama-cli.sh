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

# Check for model shortcuts and flags
MODEL="$DEFAULT_MODEL"
GENERATE_EMBEDDINGS=true
PROMPT_ARGS=("$@")

# Handle model shortcuts and flags
if [[ $# -gt 1 ]]; then
    case "$1" in
        "gem")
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
RESPONSE=$(curl -s http://localhost:11434/api/generate \
  -H 'Content-Type: application/json' \
  -d "{
    \"model\": \"$MODEL\",
    \"prompt\": \"$PROMPT_CLEANED\",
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

# Generate embeddings using local nomic-embed-text model (if enabled)
if [[ "$GENERATE_EMBEDDINGS" == "true" ]]; then
    echo "🔄 Generating embeddings..."
    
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
        echo "⚠️  Warning: Could not generate embeddings. Check if '$EMBED_MODEL' is available:"
        echo "   ollama list"
        echo "   Continuing without embeddings..."
        PROMPT_EMBEDDING="null"
        ANSWER_EMBEDDING="null"
    fi
else
    echo "⏭️  Skipping embeddings (--no-embeddings flag used)"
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

echo "✅ Saved to $OUTPUT_FILE"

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

echo "✅ Vector DB FAISS embedding data saved to $FAISS_OUTPUT_FILE"

# Show model performance info
echo ""
echo "📊 Model Info:"
case "$MODEL" in
    "gemma3:270m")
        echo "   Speed: ⚡ Fast (291 MB)"
        echo "   Use case: Quick questions, simple tasks"
        ;;
    "gpt-oss:20b")
        echo "   Speed: 🐌 Slower (13 GB)"
        echo "   Use case: Complex analysis, detailed responses"
        ;;
    "llama3.2:latest")
        echo "   Speed: ⚖️  Balanced (2.0 GB)"
        echo "   Use case: General conversations, good all-around"
        ;;
esac
