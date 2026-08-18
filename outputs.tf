# Вывод всех внешних IP-адресов созданных ВМ в виде Map
output "vpn_public_ips" {
  value       = { for k, v in module.vpn : k => v.external_ip }
  description = "Публичные IP-адреса всех ВМ"
}

# Вывод всех внутренних IP-адресов созданных ВМ в виде Map
output "vpn_internal_ips" {
  value       = { for k, v in module.vpn : k => v.internal_ip }
  description = "Внутренние IP-адреса всех ВМ"
}