output "external_ip" {
  value       = google_compute_instance.vm_instance.network_interface[0].access_config[0].nat_ip
  description = "Публичный IP адреса ВМ"
}

output "internal_ip" {
  value       = google_compute_instance.vm_instance.network_interface[0].network_ip
  description = "Внутренний IP адрес ВМ"
}