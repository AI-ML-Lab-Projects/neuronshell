#!/usr/bin/env bash
# Restart Ollama service properly
# Designer: Dang Hoang, AI Eng.

set -euo pipefail

echo "🔄 Restarting Ollama service..."

# Function to check if Ollama is running
check_ollama() {
    if pgrep -f "ollama serve" > /dev/null; then
        return 0  # Running
    else
        return 1  # Not running
    fi
}

# Function to wait for Ollama to be ready
wait_for_ollama() {
    local max_attempts=30
    local attempt=1
    
    echo "⏳ Waiting for Ollama to be ready..."
    
    while [ $attempt -le $max_attempts ]; do
        if curl -s http://localhost:11434/api/tags > /dev/null 2>&1; then
            echo "✅ Ollama is ready!"
            return 0
        fi
        
        echo "   Attempt $attempt/$max_attempts - waiting..."
        sleep 2
        ((attempt++))
    done
    
    echo "❌ Ollama failed to start within 60 seconds"
    return 1
}

# Step 1: Kill existing Ollama processes
echo "🛑 Stopping existing Ollama processes..."
if check_ollama; then
    echo "   Found running Ollama processes, stopping..."
    pkill -f "ollama serve" || true
    sleep 3
    
    # Force kill if still running
    if check_ollama; then
        echo "   Force killing remaining processes..."
        pkill -9 -f "ollama serve" || true
        sleep 2
    fi
else
    echo "   No running Ollama processes found"
fi

# Step 2: Start Ollama
echo "🚀 Starting Ollama service..."
ollama serve > /dev/null 2>&1 &
OLLAMA_PID=$!

# Step 3: Wait for Ollama to be ready
if wait_for_ollama; then
    echo "✅ Ollama restarted successfully!"
    echo "   PID: $OLLAMA_PID"
    echo "   URL: http://localhost:11434"
    
    # Step 4: Show available models
    echo ""
    echo "📋 Available models:"
    ollama list
    
    # Step 5: Test with a quick request
    echo ""
    echo "🧪 Testing with a quick request..."
    if curl -s http://localhost:11434/api/generate \
        -H 'Content-Type: application/json' \
        -d '{"model": "gemma3:270m", "prompt": "hello", "stream": false}' \
        | jq -r '.response // "ERROR"' | grep -q "Hello"; then
        echo "✅ Test successful - Ollama is working properly!"
    else
        echo "⚠️  Test failed - Ollama may need model refresh"
        echo "   Try running: ollama pull gemma3:270m"
    fi
    
else
    echo "❌ Failed to restart Ollama"
    echo "   Check logs for errors"
    exit 1
fi

echo ""
echo "🎉 Ollama restart complete!"
echo "   You can now use: gem, llama, gpt commands"
