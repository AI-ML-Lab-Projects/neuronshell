#!/usr/bin/env bash
# Gemini-based CLI
# Designer: Dang Hoang, AI Eng.

set -euo pipefail

# CONFIGURATION
GEMINI_MODEL="gemini-2.0-flash-lite"
OPENAI_EMBED_MODEL="text-embedding-3-small"  # or "text-embedding-3-large"
OUTPUT_DIR="./outputs"
mkdir -p "$OUTPUT_DIR"

# Ensure API keys are set
: "${API_KEY:?Please set OPENAI_API_KEY}"
: "${GEM_API_KEY:?Please set GEM_API_KEY}"

# Get prompt from input
PROMPT="$*"
PROMPT_LOWER=$(echo "$PROMPT" | tr '[:upper:]' '[:lower:]')
PROMPT_CLEANED="${PROMPT_LOWER/#gem: /}"

# Function to show usage
show_usage() {
    echo "💎 Gemini CLI - Google Gemini 2.0 Flash Lite Interface"
    echo "====================================================="
    echo ""
    echo "Usage: $0 <prompt>"
    echo ""
    echo "🎯 Features:"
    echo "  - Uses Google Gemini 2.0 Flash Lite model"
    echo "  - Automatic embedding generation"
    echo "  - Conversation history storage"
    echo "  - Fast and efficient responses"
    echo ""
    echo "💡 Examples:"
    echo "  $0 'hello world'"
    echo "  $0 'explain machine learning'"
    echo "  $0 'write a poem about coding'"
    echo ""
    echo "📁 Output Files:"
    echo "  Text files:     ./outputs/gemini_response_TIMESTAMP.txt"
    echo "  Vector files:   ./outputs/gemini_response_TIMESTAMP_faiss.json"
    echo ""
    echo "🔧 Requirements:"
    echo "  - GEM_API_KEY environment variable must be set"
    echo "  - OPENAI_API_KEY for embeddings (uses OpenAI embedding model)"
    echo "  - curl and jq must be installed"
    echo ""
    echo "🛠️  Troubleshooting:"
    echo "  echo \$GEM_API_KEY      # Check if Gemini API key is set"
    echo "  echo \$OPENAI_API_KEY   # Check if OpenAI API key is set"
    echo "  source ~/.zshrc         # Reload environment variables"
}

if [[ -z "$PROMPT_CLEANED" ]] || [[ "$PROMPT_CLEANED" == "-h" ]] || [[ "$PROMPT_CLEANED" == "--help" ]]; then
  show_usage
  exit 0
fi

# Escape prompt for Gemini
ESCAPED_PROMPT=$(printf '%s' "Provide a concise answer. Otherwise, respond normally. Prompt: $PROMPT_CLEANED" | jq -Rsa .)

# Get response from Gemini
RESPONSE=$(curl -s "https://generativelanguage.googleapis.com/v1beta/models/${GEMINI_MODEL}:generateContent?key=$GEM_API_KEY" \
  -H 'Content-Type: application/json' \
  -X POST \
  -d "{
    \"contents\": [
      {
        \"parts\": [
          {
            \"text\": ${ESCAPED_PROMPT}
          }
        ]
      }
    ]
  }")

ANSWER=$(echo "$RESPONSE" | jq -r '.candidates[0].content.parts[0].text')
echo -e "💎: $ANSWER"

# ESCAPE content for embedding safely
ESCAPED_PROMPT_FOR_EMBED=$(printf '%s' "$PROMPT" | jq -Rs .)
ESCAPED_ANSWER_FOR_EMBED=$(printf '%s' "$ANSWER" | jq -Rs .)

# Get embedding for prompt
PROMPT_EMBEDDING_RESPONSE=$(curl -s https://api.openai.com/v1/embeddings \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  -d "{
    \"input\": $ESCAPED_PROMPT_FOR_EMBED,
    \"model\": \"$OPENAI_EMBED_MODEL\"
  }")

PROMPT_EMBEDDING=$(echo "$PROMPT_EMBEDDING_RESPONSE" | jq -c '.data[0].embedding')

# Get embedding for answer
ANSWER_EMBEDDING_RESPONSE=$(curl -s https://api.openai.com/v1/embeddings \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  -d "{
    \"input\": $ESCAPED_ANSWER_FOR_EMBED,
    \"model\": \"$OPENAI_EMBED_MODEL\"
  }")

ANSWER_EMBEDDING=$(echo "$ANSWER_EMBEDDING_RESPONSE" | jq -c '.data[0].embedding')

# Save everything to a timestamped file
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
OUTPUT_FILE="${OUTPUT_DIR}/gemini_response_${TIMESTAMP}.txt"

{
  echo "Prompt: $PROMPT"
  echo ""
  echo "Answer:"
  echo "$ANSWER"
  echo ""
  echo "Prompt Embedding (OpenAI - $OPENAI_EMBED_MODEL):"
  echo "$PROMPT_EMBEDDING"
  echo ""
  echo "Answer Embedding (OpenAI - $OPENAI_EMBED_MODEL):"
  echo "$ANSWER_EMBEDDING"
} > "$OUTPUT_FILE"

echo "✅ Saved to $OUTPUT_FILE"


# Save embeddings to FAISS-compatible JSON
FAISS_OUTPUT_FILE="${OUTPUT_DIR}/gemini_response_${TIMESTAMP}_faiss.json"

jq -n --arg prompt_id "prompt" \
      --arg prompt_text "$PROMPT" \
      --argjson prompt_embedding "$PROMPT_EMBEDDING" \
      --arg answer_id "answer" \
      --arg answer_text "$ANSWER" \
      --argjson answer_embedding "$ANSWER_EMBEDDING" \
      '[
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
      ]' > "$FAISS_OUTPUT_FILE"

echo "✅ Vector DB FAISS embedding data saved to $FAISS_OUTPUT_FILE"

