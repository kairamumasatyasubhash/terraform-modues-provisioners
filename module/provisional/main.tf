provider "google" {
    project =  "subash-469507"
    region = "us-central1" 

  
}

//file example
# resource "google_compute_instance" "name" {
#     name = "subbu-vm" 
#     zone = "us-central1-f" 
#     machine_type =  "e2-medium"
#     boot_disk {
#       initialize_params {
#         image = "debian-12" 
#       }
#     }
#     network_interface {
#       network = "default"
#       access_config {
        
#       }
#     }
#     metadata = {
#         ssh-keys = "subhash:${file("./subbukey.pub")}"
#     }
#     provisioner "file" {
#         source = "subhush.py"
#         destination = "/home/subhash/subhush.py"
      
#     }
#     connection {
#       type = "ssh"
#       user = "subhash"
#       host = self.network_interface[0].access_config[0].nat_ip
#       private_key = file("./subbukey")

#     }
  
# }

//remote-execution
# resource "google_compute_instance" "name" {
#     name = "subbu-vm" 
#     zone = "us-central1-f" 
#     machine_type =  "e2-medium"
#     boot_disk {
#       initialize_params {
#         image = "debian-12" 
#       }
#     }
#     network_interface {
#       network = "default"
#       access_config {
        
#       }
#     }
#     metadata = {
#         ssh-keys = "subhash:${file("./subbukey.pub")}"
#     }
#     provisioner "remote-exec" {
#       inline = [  
#         "sudo apt update -y","sudo apt install openjdk-17-jdk -y"
#       ]
      
#     }
#     connection {
#       type = "ssh"
#       user = "subhash"
#       host = self.network_interface[0].access_config[0].nat_ip
#       private_key = file("./subbukey")

#     }
  
# }



//local-execution
resource "google_compute_instance" "name" {
    name = "subbu-vm" 
    zone = "us-central1-f" 
    machine_type =  "e2-medium"
    boot_disk {
      initialize_params {
        image = "debian-12" 
      }
    }
    network_interface {
      network = "default"
      access_config {
        
      }
    }
    metadata = {
        ssh-keys = "subhash:${file("./subbukey.pub")}"
    }
    provisioner "local-exec" {
       command = "echo ${self.network_interface[0].access_config[0].nat_ip} >ip.txt"
    }
    connection {
      type = "ssh"
      user = "subhash"
      host = self.network_interface[0].access_config[0].nat_ip
      private_key = file("./subbukey")

    }
  
}




