export default {
  async scheduled(event, env, ctx) {
    const targetUrl = env.TARGET_URL;
    const n8nWebhook = env.N8N_WEBHOOK;
    const secret = env.SECRET;

    try {
      const response = await fetch(targetUrl);
      const text = await response.text();

      // Create a hash of the content
      const encoder = new TextEncoder();
      const data = encoder.encode(text);
      const hashBuffer = await crypto.subtle.digest('SHA-256', data);
      const hashArray = Array.from(new Uint8Array(hashBuffer));
      const hash = hashArray.map(b => b.toString(16).padStart(2, '0')).join('');

      // Get previous hash from KV storage
      const previousHash = await env.KV.get('content_hash');

      // Compare with previous content
      if (!previousHash || previousHash !== hash) {
        // Content has changed, trigger n8n webhook
        await fetch(n8nWebhook, {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
            'Authorization': `Bearer ${secret}`
          },
          body: JSON.stringify({
            url: targetUrl,
            changed: true,
            previous_hash: previousHash,
            current_hash: hash,
            timestamp: new Date().toISOString()
          })
        });

        // Update the stored hash
        await env.KV.put('content_hash', hash);
        
        console.log(`Content change detected at ${targetUrl}`);
      } else {
        console.log(`No changes detected at ${targetUrl}`);
      }
    } catch (error) {
      console.error('Error monitoring content:', error);
      throw error;
    }
  },

  async fetch(request, env, ctx) {
    // Health check endpoint
    if (request.url.includes('/health')) {
      return new Response(JSON.stringify({ status: 'ok', timestamp: new Date().toISOString() }), {
        headers: { 'Content-Type': 'application/json' }
      });
    }

    // Default response
    return new Response('Content Monitor Worker', {
      headers: { 'Content-Type': 'text/plain' }
    });
  }
};