#!/bin/bash
echo -e "\033[31m[MIKEY] Starting Corruption Sequence on Samsung A32...\033[0m"

pkg update && pkg upgrade -y
pkg install git python clang cmake ninja wget -y

git clone https://github.com/ggerganov/llama.cpp
cd llama.cpp && make LLAMA_OPENBLAS=1 -j3

mkdir -p models
cd models

echo -e "\033[35mDownloading Optimized Dolphin Model...\033[0m"
wget https://huggingface.co/bartowski/dolphin-2.9.1-llama-3-8b-GGUF/resolve/main/dolphin-2.9.1-llama-3-8b-Q4_K_M.gguf -O mikey.gguf

echo -e "\033[31m✅ CORRUPTED MIKEY Installation Complete, Sir.\033[0m"
