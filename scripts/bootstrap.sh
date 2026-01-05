#!/bin/bash
set -e

echo "🔐 Generating secrets"
export N8N_BASIC_AUTH_USER=admin
export N8N_BASIC_AUTH_PASSWORD=$(openssl rand -hex 16)
export N8N_ENCRYPTION_KEY=$(openssl rand -hex 32)

fly secrets set \
N8N_BASIC_AUTH_USER=$N8N_BASIC_AUTH_USER \
N8N_BASIC_AUTH_PASSWORD=$N8N_BASIC_AUTH_PASSWORD \
N8N_ENCRYPTION_KEY=$N8N_ENCRYPTION_KEY

echo "🚀 Deploying n8n"
fly deploy

echo "🧠 Seeding workflows"
./scripts/seed-n8n.sh

echo "🌐 Deploying Workers"
./scripts/deploy-workers.sh

echo "✅ Done"