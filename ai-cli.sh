#!/usr/bin/env bash
# Smart AI CLI
# Designer: Dang Hoang, AI Eng.

set -euo pipefail

MODEL="gpt-4o"
OPENAI_EMBED_MODEL="text-embedding-3-small"  # or "text-embedding-3-large"
API_URL="https://api.openai.com/v1/chat/completions"
##PROMPT="${*,,}"
PROMPT="$*"
PROMPT=$(echo "$PROMPT" | tr '[:upper:]' '[:lower:]')
PROMPT="${PROMPT/#ai: /}"  # still strips "ai: " prefix
PROMPT="${PROMPT/#ai: /}"

# Function to show usage
show_usage() {
    echo "🤖 OpenAI CLI - GPT-4o Interface"
    echo "================================="
    echo ""
    echo "Usage: $0 <prompt>"
    echo ""
    echo "🎯 Features:"
    echo "  - Uses OpenAI GPT-4o model"
    echo "  - Smart command detection (can execute shell commands)"
    echo "  - Supports file operations, system commands, and development tools"
    echo "  - Automatic embedding generation"
    echo "  - Conversation history storage"
    echo ""
    echo "💡 Examples:"
    echo "  $0 'hello world'"
    echo "  $0 'explain quantum computing'"
    echo "  $0 'zip my files'  # Will detect and offer to run zip command"
    echo "  $0 'compress to tar'  # Will detect and offer to run tar command"
    echo "  $0 'copy file.txt to backup/'  # Will detect and offer to run cp command"
    echo "  $0 'find all .txt files'  # Will detect and offer to run find command"
    echo "  $0 'create a new directory'  # Will detect and offer to run mkdir command"
    echo "  $0 'show system information'  # Will detect and offer to run uname command"
    echo "  $0 'check disk usage'  # Will detect and offer to run df command"
    echo "  $0 'list running processes'  # Will detect and offer to run ps command"
    echo ""
    echo "📁 Output Files:"
    echo "  Text files:     ./outputs/openai_response_TIMESTAMP.txt"
    echo "  Vector files:   ./outputs/openai_response_TIMESTAMP_faiss.json"
    echo ""
    echo "🔧 Requirements:"
    echo "  - OPENAI_API_KEY environment variable must be set"
    echo "  - curl and jq must be installed"
    echo ""
    echo "🛠️  Troubleshooting:"
    echo "  echo \$OPENAI_API_KEY  # Check if API key is set"
    echo "  source ~/.zshrc       # Reload environment variables"
}

if [[ -z "$PROMPT" ]] || [[ "$PROMPT" == "-h" ]] || [[ "$PROMPT" == "--help" ]]; then
  show_usage
  exit 0
fi

REQUEST=$(jq -n \
  --arg model "$MODEL" \
  --arg prompt "$PROMPT" \
  '{
    model: $model,
    messages: [
      {
        role: "system",
        content: "You are a helpful assistant. If the user asks to perform file operations, system administration, network operations, process management, or any shell commands, include a valid shell command in your response. Otherwise, respond normally."
      },
      { role: "user", content: $prompt }
    ]
  }')

RESPONSE=$(curl -s "$API_URL" \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  -d "$REQUEST")

ANSWER=$(echo "$RESPONSE" | jq -r '.choices[0].message.content')

# Show the full answer
echo -e "🤖: $ANSWER"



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


# Create outputs directory if it doesn't exist
OUTPUT_DIR="./outputs"
mkdir -p "$OUTPUT_DIR"

# Generate timestamped output file path
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
OUTPUT_FILE="${OUTPUT_DIR}/openai_response_${TIMESTAMP}.txt"

# Save prompt and answer to file
{
  echo "Prompt: $PROMPT"
  echo ""
  echo "Answer:"
  echo "$ANSWER"
} > "$OUTPUT_FILE"

echo "✅ Saved to $OUTPUT_FILE"

#################################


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
OUTPUT_FILE="${OUTPUT_DIR}/openai_response_${TIMESTAMP}.txt"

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

echo "✅ Saved to $OUTPUT_FILE with Embedding."


# Save embeddings to FAISS-compatible JSON
FAISS_OUTPUT_FILE="${OUTPUT_DIR}/openai_response_${TIMESTAMP}_faiss.json"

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


