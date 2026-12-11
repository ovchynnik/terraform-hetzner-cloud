resource "hcloud_ssh_key" "jira_ssh_key" {
  name       = "${var.server_name}-key"
  public_key = var.deployment_ssh_public_key
}
