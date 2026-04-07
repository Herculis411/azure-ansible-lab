output "public_ips" {
  description = "Public IPs of all VMs in vm_roles order: web1, web2, app1, db1"
  value       = azurerm_public_ip.public_ip[*].ip_address
}

output "vm_names" {
  description = "VM name to public IP mapping"
  value       = { for i, ip in azurerm_public_ip.public_ip : var.vm_roles[i] => ip.ip_address }
}

output "ssh_commands" {
  description = "Ready-to-run SSH commands for each VM"
  value       = [for ip in azurerm_public_ip.public_ip : "ssh azureuser@${ip.ip_address}"]
}