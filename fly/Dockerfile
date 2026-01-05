FROM n8nio/n8n:latest

# Install additional dependencies if needed
RUN apt-get update && apt-get install -y openssl && rm -rf /var/lib/apt/lists/*

# Set environment variables for security and configuration
ENV N8N_HOST=0.0.0.0
ENV N8N_PORT=5678
ENV N8N_PROTOCOL=https
ENV N8N_BASIC_AUTH_ACTIVE=true
ENV N8N_DIAGNOSTICS_ENABLED=false
ENV N8N_PERSONALIZATION_ENABLED=false
ENV NODE_OPTIONS="--max-old-space-size=4096"

# Create non-root user for security
USER node

# Expose the port
EXPOSE 5678

# Start n8n
CMD ["n8n", "start"]