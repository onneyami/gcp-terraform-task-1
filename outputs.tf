output "vm_1_public_ip" {
  value = module.vpn_vm_1.external_ip
}

output "vm_2_public_ip" {
  value = module.vpn_vm_2.external_ip
}