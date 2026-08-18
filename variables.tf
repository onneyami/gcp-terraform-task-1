variable "project_id" {
  type        = string
  description = "GCP Project ID"
}

variable "region" {
  type    = string
  default = "europe-north1"
}

variable "ssh_pub_key" {
  type        = string
  description = "Твой публичный SSH ключ"
}