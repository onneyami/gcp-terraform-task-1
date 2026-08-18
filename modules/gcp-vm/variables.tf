variable "instance_name" {
  type        = string
  description = "Имя виртуальной машины"
}

variable "machine_type" {
  type        = string
  default     = "e2-standard-4"
  description = "Тип инстанса ВМ"
}

variable "zone" {
  type        = string
  default     = "europe-north1-a"
  description = "Зона размещения ВМ"
}

variable "image" {
  type        = string
  default     = "ubuntu-os-cloud/ubuntu-2204-lts"
  description = "Образ ОС"
}

variable "network_name" {
  type        = string
  default     = "default"
  description = "Имя VPC сети"
}

variable "ssh_user" {
  type        = string
  default     = "root"
  description = "Пользователь SSH"
}

variable "ssh_pub_key" {
  type        = string
  description = "Публичный SSH ключ"
}