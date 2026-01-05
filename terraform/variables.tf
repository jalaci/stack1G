variable "app_name" {
  description = "Name of the Fly.io application"
  type        = string
  default     = "run-this-stack"
}

variable "fly_org" {
  description = "Fly.io organization slug"
  type        = string
}

variable "region" {
  description = "Region for deployment"
  type        = string
  default     = "lax"
}

variable "volume_size" {
  description = "Size of the volume in GB"
  type        = number
  default     = 10
}

variable "n8n_username" {
  description = "Username for n8n basic auth"
  type        = string
  default     = "admin"
}

variable "n8n_password" {
  description = "Password for n8n basic auth"
  type        = string
  sensitive   = true
}