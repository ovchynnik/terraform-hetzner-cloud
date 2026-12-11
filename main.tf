locals {
  tags = {
    "owner"       = "demo"
    "environment" = "testing"
    "Terraform"   = "true"
  }
  tags_jira = merge(local.tags, {
    "it_component" = "Jira"
    "creator"      = "demo"
    "role"         = "jira-app"
    "deployment"   = var.server_name
  })

  tags_jira_fw = merge(local.tags, {
    "it_component" = "Jira"
    "creator"      = "demo"
    "role"         = "jira-fw"
  })
}

resource "hcloud_primary_ip" "jira_app_ip" {
  name        = "${var.server_name}-ip"
  location    = var.location
  type        = "ipv4"
  auto_delete = false
}

resource "hcloud_firewall" "jira_fw" {
  name   = "${var.server_name}-fw"
  labels = local.tags_jira_fw

  apply_to {
    label_selector = "deployment=${var.server_name}"
  }

  rule {
    direction   = "in"
    protocol    = "tcp"
    port        = "22"
    source_ips  = var.allowed_source_ips
    description = "SSH Access via VPN Only"
  }

  rule {
    direction  = "in"
    protocol   = "icmp"
    source_ips = var.allowed_source_ips
  }
  rule {
    direction   = "in"
    protocol    = "tcp"
    port        = "80"
    source_ips  = var.allowed_source_ips
    description = "Restricted HTTP access"
  }
  rule {
    direction   = "in"
    protocol    = "tcp"
    port        = "443"
    source_ips  = var.allowed_source_ips # Обмежено дозволеними джерелами
    description = "Restricted HTTPS access"
  }
}

resource "hcloud_server" "jira" {
  name        = var.server_name
  server_type = var.server_type
  image       = "ubuntu-24.04"
  location    = var.location
  ssh_keys    = [hcloud_ssh_key.jira_ssh_key.id]

  public_net {
    ipv4_enabled = true
    ipv4         = hcloud_primary_ip.jira_app_ip.id
    ipv6_enabled = false
  }

  labels = local.tags_jira

  backups                  = true
  delete_protection        = true
  rebuild_protection       = true
  shutdown_before_deletion = true
}

resource "hcloud_volume" "jira_data" {
  name              = "${var.server_name}-data"
  size              = var.volume_size
  server_id         = hcloud_server.jira.id
  automount         = false
  format            = "ext4"
  delete_protection = true
  labels            = local.tags_jira
}
