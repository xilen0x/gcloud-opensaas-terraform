terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

# Firewall rules
resource "google_compute_firewall" "opensaas" {
  name    = "opensaas-firewall"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["22", "80", "443"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["opensaas"]
}

# VM instance
resource "google_compute_instance" "opensaas" {
  name         = "opensaas-vm"
  machine_type = var.machine_type
  zone         = var.zone

  tags = ["opensaas"]

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
      size  = 30
      type  = "pd-standard"
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${file(var.ssh_public_key_path)}"
  }

  scheduling {
    preemptible         = false
    on_host_maintenance = "MIGRATE"
  }
}