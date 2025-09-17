resource "google_compute_instance" "my_vm" {
    name =  var.vm_name
    zone =  var.vm_zone
    machine_type = var.vm_machine
    boot_disk {
      initialize_params {
        image = "centos-stream-9"
      }
    }
    network_interface {
      subnetwork = var.vm_subnet
      access_config {        
      }
   } 
}
variable "vm_name" {
  type = string
}
variable "vm_zone" {
  type = string
}
variable "vm_machine" {
  type = string
}
variable "vm_subnet" {
  type = string
}
output "vm_out" {
  value = google_compute_instance.my_vm.id
}