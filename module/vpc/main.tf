resource "google_compute_network" "my-vpc" {
    name = var.vpc_name
    auto_create_subnetworks = false 
}

variable "vpc_name" {
  type = string
}

output "vpc_out" {
  value = google_compute_network.my-vpc.id
}
