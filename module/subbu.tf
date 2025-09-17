provider "google" {
    project = "subash-469507"
    region = "us-central1"
}
module "vpc" {
    source = "./vpc"
    vpc_name = "subhash-vpc"
}
module "subnet" {
    source = "./subnet"
    sub_name = "subbu-sub"
    sub_net = module.vpc.vpc_out
    sub_region = "us-central1"
    sub_range = "10.0.0.0/8"
    depends_on = [ module.vpc ] 
}
module "vm" {
  source = "./vm-istace"
  vm_name = "subbu-vm"
  vm_zone = "us-central1-a"
  vm_machine = "e2-medium"
  vm_subnet = module.subnet.sub_out
  depends_on = [ module.subnet ]
}