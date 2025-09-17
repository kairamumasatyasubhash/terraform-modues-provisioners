output "vpc_out" {
  value = google_compute_network.my-vpc.id
}
variable "vpc_name" {
  type = string
}
