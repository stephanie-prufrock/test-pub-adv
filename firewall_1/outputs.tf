output "firewalls-id" {
  description = "Firewall id map"
  value = { for k, v in scp_firewall.main: k => v.id }
}

