output "instance_name" {
  description = "Name of the created instance"
  value       = google_compute_instance.opensaas.name
}

output "public_ip" {
  description = "Public IP address of the instance"
  value       = google_compute_instance.opensaas.network_interface[0].access_config[0].nat_ip
}

output "ssh_command" {
  description = "SSH command to connect to the instance"
  value       = "ssh -i ~/.ssh/id_ed25519 ${var.ssh_user}@${google_compute_instance.opensaas.network_interface[0].access_config[0].nat_ip}"
}