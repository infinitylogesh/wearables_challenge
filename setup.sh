#!/bin/bash

hf_token=${1:-${HF_TOKEN:-}}
if [[ -z "$hf_token" ]]; then
  echo "Usage: $0 <hf_token>   OR   HF_TOKEN=... $0"
  exit 1
fi

export HF_TOKEN=$hf_token
TARGET_DIR="${TARGET_DIR:-wearable-ai}"


git clone https://github.com/infinitylogesh/wearables_challenge.git $TARGET_DIR

# Download the dataset from Hugging Face
hf auth login $hf_token
hf download facebook/wearable-ai \
    --repo-type dataset \
    --include "egolongqa/**" \
    --local-dir wearable-ai

# Checkout the dev branch
cd $TARGET_DIR
git checkout dev
uv sync



