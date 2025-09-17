
module "vpc-net" {
  source = "./module/vpc-dir"
  vpc-name = "subhash-vpc"
}

module "subnet1" {
  source = "./module/sub-dir"
  sub-name = "subhash-sub"
  sub-ipr = "10.0.0.0/9"
  sub-region = "us-central1"
  sub-netw = module.vpc-dir.vpcid
  depends_on = [ module.vpc-net ]
 
}

module "vm-instance" {
    source = "./module/vm-dir"
    v
}
