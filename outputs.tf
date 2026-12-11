output "jira_public_ip" {
  description = "Public IP of the Jira Server (VPN Required for access)"
  value       = hcloud_primary_ip.jira_app_ip.ip_address
}
