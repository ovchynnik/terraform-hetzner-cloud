variable "hcloud_token" {
  description = "Hetzner Cloud API Token"
  type        = string
  sensitive   = true
}

variable "deployment_ssh_public_key" {
  description = "Public SSH key contents for deployment."
  type        = string
}

variable "allowed_source_ips" {
  type        = list(string)
  description = "Authorized source CIDRs; no default."
  validation {
    condition     = length(var.allowed_source_ips) > 0 && alltrue([for ip in var.allowed_source_ips : can(cidrhost(ip, 0)) && !endswith(ip, "/0")])
    error_message = "Provide explicit restricted CIDRs; /0 is not permitted."
  }
}

variable "server_name" {
  type        = string
  description = "Deployment-specific server name."
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{0,49}$", var.server_name))
    error_message = "Use a lowercase DNS-style deployment name (max 50 characters)."
  }
}

variable "location" {
  type        = string
  description = "Authorized Hetzner location for deployment."
}


variable "server_type" {
  type        = string
  description = "Available server type in the selected location."
}

variable "volume_size" {
  type    = number
  default = 200
  validation {
    condition     = var.volume_size >= 10 && var.volume_size <= 10000 && floor(var.volume_size) == var.volume_size
    error_message = "Volume size must be an integer between 10 and 10000 GB."
  }
}
