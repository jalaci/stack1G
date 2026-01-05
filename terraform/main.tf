terraform {
  required_providers {
    fly = {
      source = "fly-apps/fly"
      version = "~> 0.0.16"
    }
  }
}

provider "fly" {
  # Fly.io provider configuration
}

# Create Fly.io app
resource "fly_app" "n8n_scraper" {
  name = var.app_name
  org  = var.fly_org
}

# Create volume for n8n data persistence
resource "fly_volume" "n8n_data" {
  app        = fly_app.n8n_scraper.name
  name       = "n8n_data"
  region     = var.region
  size       = var.volume_size
  encrypted  = true
}

# Create PostgreSQL database
resource "fly_postgres_cluster" "n8n_db" {
  name  = "${var.app_name}-db"
  app   = fly_app.n8n_scraper.name
  region = var.region
  initial_cluster_size = 1
  disk_size_gb = 10
  vms {
    cpu_kind = "shared"
    cpus = 1
    memory_mb = 1024
  }
}

# Output the application URL
output "app_url" {
  value = "https://${fly_app.n8n_scraper.name}.fly.dev"
}

output "app_name" {
  value = fly_app.n8n_scraper.name
}