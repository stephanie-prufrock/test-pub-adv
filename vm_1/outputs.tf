output "vm_id" {
  value = scp_virtual_server.vm.id
}

output "vm_ipv4" {
  value = scp_virtual_server.vm.ipv4
}

output "vm_public_ip_id" {
  value = scp_virtual_server.vm.public_ip_id
}

output "vm_nat_ipv4" {
  value = scp_virtual_server.vm.nat_ipv4
}

output "password" {
  description = "The password for the administrator account of this virtual server OS. It is base64 encoded."
  value       = nonsensitive(base64encode(length(var.admin_password) > 0 ? var.admin_password : random_password.password[0].result))
}

