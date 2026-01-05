# Run This Stack - One-Click Scraping Infrastructure

A complete, production-ready scraping stack that can be deployed with a single click. Built with n8n, Fly.io, Cloudflare, and advanced scraping tools.

## 🚀 Quick Deploy

[![Run on Fly.io](https://fly.io/button.svg)](https://fly.io/button)

Or deploy manually:

```bash
# Clone the repository
git clone https://github.com/your-username/run-this-stack.git
cd run-this-stack

# Deploy to Fly.io
fly launch --no-deploy
./scripts/bootstrap.sh
```

## 🎯 What You Get

This stack provides:

- **n8n workflow automation** - Visual workflow builder for scraping logic
- **Automatic HTTPS** - SSL certificates handled automatically
- **Authentication** - Basic auth with generated credentials
- **Persistent storage** - Fly volumes for n8n data
- **Monitoring workers** - Cloudflare Workers to monitor content changes
- **Advanced scraping tools** - Browserbase and Firecrawl integration
- **Database integration** - PostgreSQL for storing scraped content
- **Ready workflows** - Pre-built templates for common scraping patterns

## 🏗️ Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   Webhooks      │───▶│     n8n on       │───▶│   PostgreSQL    │
│   (Triggers)    │    │     Fly.io       │    │   (Storage)     │
└─────────────────┘    └──────────────────┘    └─────────────────┘
                              │
                              ▼
                    ┌──────────────────┐
                    │  Cloudflare      │
                    │   Workers        │
                    │ (Monitoring)     │
                    └──────────────────┘
```

## 🛠️ Included Workflows

### 1. Webhook to Scrape
- Accepts URLs via webhook
- Scrapes content using HTTP requests
- Normalizes and stores in database

### 2. Scheduled Content Monitor
- Periodically checks URLs for changes
- Stores previous versions
- Sends notifications when content changes

### 3. Browserbase Scraper
- Uses real browsers for complex sites
- Handles JavaScript-heavy content
- Extracts specific elements

### 4. Firecrawl Scraper
- Advanced scraping with AI-powered extraction
- Converts to markdown/html
- Removes boilerplate content

## 🔧 Configuration

### Environment Variables
The deployment automatically sets:
- `N8N_BASIC_AUTH_USER` - Generated admin username
- `N8N_BASIC_AUTH_PASSWORD` - Generated secure password
- `N8N_ENCRYPTION_KEY` - Encryption key for credentials

### Adding Browserbase/Firecrawl Integration
1. Add your API keys as Fly secrets:
```bash
fly secrets set BROWSERBASE_API_KEY=your-key
fly secrets set FIRECRAWL_API_KEY=your-key
```

2. Update n8n credentials in the UI with your API keys

## 📊 Use Cases

### Pattern 1: Change → Scrape → Normalize → Store
- Webhook → HTML/Markdown normalize → Deduplicate → Store (DB / S3) → Notify

### Pattern 2: Article Replication Engine
- Input: source URL
- Steps: Scrape → Convert to structured JSON → Re-render via template → Publish

### Pattern 3: List Aggregator
- Multiple sources → Scrape → Rank/cluster → Auto-generate summary → Publish

## 🚀 Advanced Features

### Git-Backed Publishing
- n8n commits markdown to GitHub
- Vercel/Netlify rebuilds site
- Full audit trail

### Edge-Cached API
- n8n → Cloudflare KV / R2
- Serve scraped content via API
- Ultra-low latency

### Knowledge Graph
- Scraped content → embeddings
- Query via semantic search
- Personal "internet mirror"

## 🔐 Security & Trust Model

### For devices → n8n
- Cloudflare Access
- mTLS (advanced)
- Signed HMAC headers

### For serverless → n8n
- Short-lived tokens
- IP-restricted webhook URLs
- Rotating secrets

## 🎨 Unique Features

### "Scrape Once, Serve Everywhere"
One scrape → many formats:
- Markdown
- JSON
- RSS
- API
- Email digest

### "Anti-Noise Scraper"
- Diff DOM trees
- Ignore ads/nav
- Trigger only on semantic changes

### "Content Time Machine"
- Snapshot pages weekly
- Track narrative drift
- Auto-diff summaries

### "Human-in-the-Loop Publishing"
- n8n sends draft
- You approve via mobile
- Auto-publish on approval

## 🛠️ Development

### Local Development
```bash
# Install dependencies
npm install

# Run locally (requires n8n to be installed)
npm run dev
```

### Adding New Workflows
1. Create workflow JSON in `n8n/workflows/`
2. Update `scripts/seed-n8n.sh` to include the new workflow
3. Redeploy or manually import in n8n UI

### Testing
```bash
npm run test
```

## 📋 Roadmap

- [ ] PR-based preview stacks
- [ ] One-click mirrors of knowledge sources
- [ ] Shared automation sessions
- [ ] Enhanced authentication options
- [ ] More scraping integrations

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📄 License

MIT