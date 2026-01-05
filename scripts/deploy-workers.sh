#!/bin/bash
set -e

echo "🌐 Deploying Cloudflare Workers..."

# Check if wrangler is installed
if ! command -v wrangler &> /dev/null; then
    echo "Wrangler not found. Installing..."
    npm install -g wrangler
fi

# Navigate to workers directory
cd workers

# Deploy the worker
wrangler deploy --name content-monitor

echo "✅ Cloudflare Workers deployed successfully"