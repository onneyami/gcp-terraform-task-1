provider "google" {
  project = var.project_id
  region  = var.region
}

# 1. Создаем VPC сеть
resource "google_compute_network" "custom_vpc" {
  name                    = "custom-vpc"
  auto_create_subnetworks = true
}

# 2. Создаем правила Firewall (для SSH, HTTP, HTTPS и WireGuard)
resource "google_compute_firewall" "allow_services" {
  name    = "allow-custom-services"
  network = google_compute_network.custom_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["22", "80", "443", "51821", "3001"]
  }

  allow {
    protocol = "udp"
    ports    = ["51820"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["vpn-server"]
}

# 3. Вызов модуля для ПЕРВОЙ ВМ
module "vpn_vm_1" {
  source        = "./modules/gcp-vm"
  instance_name = "vpn-vm-1"
  network_name  = google_compute_network.custom_vpc.name
  machine_type  = "e2-standard-4"
  zone          = "${var.region}-b"
  ssh_pub_key   = var.ssh_pub_key
}

# 4. Вызов модуля для ВТОРОЙ ВМ
module "vpn_vm_2" {
  source        = "./modules/gcp-vm"
  instance_name = "vpn-vm-2"
  network_name  = google_compute_network.custom_vpc.name
  machine_type  = "e2-standard-4"
  zone          = "${var.region}-b"
  ssh_pub_key   = var.ssh_pub_key
}