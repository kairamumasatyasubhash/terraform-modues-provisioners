resource "google_compute_subnetwork" "my_sub" {
    name = var.sub_name
    network = var.sub_net
    region = var.sub_region
    ip_cidr_range =  var.sub_range     
}
variable "sub_name" {
    type = string  
}
variable "sub_net" {
    type = string  
}
variable "sub_region" {
    type = string
}
variable "sub_range" {
    type = string
}
output "sub_out" {
  value = google_compute_subnetwork.my_sub.id
}
