variable "project_id" {
  type        = string
  description = "GCP project ID"
}

variable "region" {
  type        = string
  description = "GCP region"
  default     = "us-central1"
}

variable "zone" {
  type        = string
  description = "GCP zone"
  default     = "us-central1-a"
}

variable "machine_type" {
  type        = string
  description = "GCP machine type"
  default     = "e2-micro"
}

variable "ssh_public_key_path" {
  type        = string
  description = "Path to SSH public key"
}

variable "ssh_user" {
  type        = string
  description = "SSH username for the VM"
}