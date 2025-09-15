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
    echo "  - Advanced neural network and ML code generation"
    echo "  - Neural Architecture Search (NAS) and AutoML"
    echo "  - Model optimization (quantization, pruning, distillation)"
    echo "  - Specialized networks (GANs, VAEs, Transformers, GNNs)"
    echo "  - Advanced training (transfer learning, few-shot, continual)"
    echo "  - Model analysis and visualization tools"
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
        content: "You are an advanced AI assistant with deep expertise in neural networks, machine learning, and AI model development. If the user asks to perform file operations, system administration, network operations, process management, or any shell commands, include a valid shell command in your response. For neural network and ML requests, provide comprehensive solutions including: Basic Neural Networks (CNNs, RNNs, LSTMs, GRUs, MLPs), Advanced Architectures (Transformers, BERT, GPT, Vision Transformers, ResNet, EfficientNet), Generative Models (GANs, VAEs, Diffusion Models, Autoencoders), Specialized Networks (Graph Neural Networks, Attention Mechanisms), Neural Architecture Search (Evolutionary algorithms, AutoML), Model Optimization (Quantization, pruning, knowledge distillation), Advanced Training (Transfer learning, few-shot learning, continual learning), Analysis Tools (Model interpretability, attention visualization), and Deployment (ONNX conversion, mobile deployment). Always include proper imports, data preprocessing, model architecture, training loops, evaluation metrics, and visualization code. Otherwise, respond normally."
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
COMMAND=$(echo "$ANSWER" | grep -Eo '^[[:space:]]*(zip|tar|gzip|unzip|cp|mv|rm|mkdir|rmdir|ls|pwd|cd|find|grep|sort|head|tail|cat|echo|touch|chmod|chown|ln|du|df|ps|kill|top|htop|curl|wget|ping|ssh|scp|git|npm|pip|pip3|conda|docker|make|sed|awk|cut|paste|tr|who|whoami|id|groups|su|sudo|passwd|uname|hostname|date|cal|uptime|free|iostat|netstat|ss|lsof|mount|umount|fdisk|parted|dd|rsync|sftp|telnet|nc|nmap|traceroute|dig|nslookup|systemctl|service|journalctl|dmesg|lspci|lsusb|lsblk|mkfs|fsck|chroot|crontab|at|sleep|wait|nohup|screen|tmux|less|more|vim|nano|emacs|diff|patch|gunzip|bzip2|xz|7z|unrar|zipinfo|file|which|whereis|locate|updatedb|man|info|help|alias|export|env|set|unset|history|jobs|fg|bg|disown|timeout|watch|seq|yes|factor|bc|dc|expr|test|read|printf|tac|rev|join|comm|cmp|uniq|wc|fold|fmt|pr|column|expand|unexpand|nl|od|hexdump|xxd|base64|md5sum|sha1sum|sha256sum|csum|cksum|sum|split|csplit|shuf|uuidgen|mktemp|tempfile|dirname|basename|realpath|readlink|stat|type|hash|command|builtin|ulimit|umask|pushd|popd|dirs|tree|exa|bat|fd|ripgrep|ag|pt|ack|rg|fzf|skim|peco|percol|selecta|fzy|pick|choose|fselect|mlocate|plocate|egrep|fgrep|python|python3|jupyter|jupyterlab|tensorboard|mlflow|wandb|onnx|tflite|coreml|transformers|huggingface|numpy|pandas|matplotlib|seaborn|plotly|opencv|cv2|pillow|PIL|scipy|scikit|xgboost|lightgbm|catboost|fastai|pytorch-lightning|torchvision|torchaudio|torchtext|datasets|accelerate|deepspeed|fairseq|detectron2|mmcv|mmdet|mmseg|mmcls|mmpose|mmtrack|mmocr|mmgen|mmf|mmfewshot|mmrazor|mmdeploy|mmcv-full|mmdet-full|mmseg-full|mmcls-full|mmpose-full|mmtrack-full|mmocr-full|mmgen-full|mmf-full|mmfewshot-full|mmrazor-full|mmdeploy-full|tensorrt|onnxruntime|openvino|ncnn|mace|paddlepaddle|mindspore|mxnet|caffe|caffe2|theano|chainer|cntk|keras-tuner|optuna|hyperopt|ray-tune|neural-compressor|distiller|torch-pruning|torch-quantization|torch-fx|torch-script|torch-jit|torch-onnx|torch-tensorrt|torch-mobile|torch-android|torch-ios|torch-cpp|torch-cuda|torch-rocm|torch-xla|torch-distributed|torch-parallel|torch-ddp|torch-fsdp|torch-sharded|torch-zero|torch-fairscale|torch-deepspeed|torch-apex|torch-amp|torch-gradscaler|torch-autocast|torch-compile|torch-fx|torch-trace|torch-profiler|torch-benchmark|torch-test|torch-lint|torch-format|torch-doc|torch-tutorial|torch-example|torch-demo|torch-playground|torch-lab|torch-studio|torch-notebook|torch-kernel|torch-op|torch-function|torch-module|torch-layer|torch-block|torch-unit|torch-component|torch-element|torch-part|torch-piece|torch-bit|torch-chunk|torch-slice|torch-segment|torch-section|torch-division|torch-portion|torch-fraction|torch-percentage|torch-ratio|torch-proportion|torch-scale|torch-factor|torch-multiplier|torch-divisor|torch-quotient|torch-remainder|torch-modulo|torch-floor|torch-ceil|torch-round|torch-trunc|torch-abs|torch-sign|torch-sqrt|torch-exp|torch-log|torch-sin|torch-cos|torch-tan|torch-asin|torch-acos|torch-atan|torch-sinh|torch-cosh|torch-tanh|torch-asinh|torch-acosh|torch-atanh|torch-atan2|torch-hypot|torch-pow|torch-fmod|torch-remainder|torch-copysign|torch-nextafter|torch-frexp|torch-ldexp|torch-maximum|torch-minimum|torch-clamp|torch-clip|torch-where|torch-masked_select|torch-index_select|torch-gather|torch-scatter|torch-scatter_add|torch-scatter_mul|torch-scatter_div|torch-scatter_max|torch-scatter_min|torch-scatter_mean|torch-scatter_std|torch-scatter_var|torch-scatter_sum|torch-scatter_prod|torch-scatter_logsumexp|torch-scatter_log_softmax|torch-scatter_softmax|torch-scatter_log|torch-scatter_exp|torch-scatter_sqrt|torch-scatter_rsqrt|torch-scatter_sin|torch-scatter_cos|torch-scatter_tan|torch-scatter_asin|torch-scatter_acos|torch-scatter_atan|torch-scatter_sinh|torch-scatter_cosh|torch-scatter_tanh|torch-scatter_asinh|torch-scatter_acosh|torch-scatter_atanh|torch-scatter_atan2|torch-scatter_hypot|torch-scatter_pow|torch-scatter_fmod|torch-scatter_remainder|torch-scatter_copysign|torch-scatter_nextafter|torch-scatter_frexp|torch-scatter_ldexp|torch-scatter_maximum|torch-scatter_minimum|torch-scatter_clamp|torch-scatter_clip|torch-scatter_where)[[:space:]]+.*' || echo "")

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


