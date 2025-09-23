resource "google_compute_subnetwork" "my_sub" {
    name = var.sub_name
    network = var.sub_net
    region = var.sub_region
    ip_cidr_range =  var.sub_range     
}
