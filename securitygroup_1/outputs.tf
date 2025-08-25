output "security_groups-id" {
  description = "Security Group id map"
  value = { for k, v in scp_security_group.main: k => v.id }
}
