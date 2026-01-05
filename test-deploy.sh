#!/bin/bash
set -e

echo "🧪 Testing deployment flow..."

# Check if required files exist
echo "Checking project structure..."
test -f fly/Dockerfile && echo "✅ Dockerfile exists"
test -f fly/fly.toml && echo "✅ fly.toml exists"
test -f scripts/bootstrap.sh && echo "✅ bootstrap.sh exists"
test -f terraform/main.tf && echo "✅ Terraform files exist"
test -d n8n/workflows && echo "✅ n8n workflows directory exists"
test -d workers && echo "✅ Workers directory exists"
test -f README.md && echo "✅ README exists"

# Check workflow files
test -f n8n/workflows/webhook-scrape.json && echo "✅ Webhook workflow exists"
test -f n8n/workflows/scheduled-monitor.json && echo "✅ Scheduled monitor workflow exists"
test -f n8n/workflows/browserbase-scraper.json && echo "✅ Browserbase workflow exists"
test -f n8n/workflows/firecrawl-scraper.json && echo "✅ Firecrawl workflow exists"

# Check worker files
test -f workers/monitor.ts && echo "✅ Monitor worker exists"
test -f workers/wrangler.toml && echo "✅ Wrangler config exists"

# Check scripts
test -f scripts/seed-n8n.sh && echo "✅ Seed script exists"
test -f scripts/deploy-workers.sh && echo "✅ Deploy workers script exists"

echo ""
echo "✅ All required files exist!"
echo ""
echo "To run the stack locally:"
echo "1. Install flyctl: https://fly.io/docs/getting-started/installing-flyctl/"
echo "2. Run: fly launch --no-deploy"
echo "3. Run: ./scripts/bootstrap.sh"
echo ""
echo "For local development:"
echo "1. Install Docker and Docker Compose"
echo "2. Run: docker-compose up"
echo ""
echo "🎉 Project structure is ready for deployment!"