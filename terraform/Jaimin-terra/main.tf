##### main. main.tf####

provider "aws" {
  region = "${var.region}"
  profile = "${var.profile}"
}


module "network" {
  source = "./network"
  vpc_cidr = "${var.vpc_cidr}"
  public_cidrs = "${var.public_cidrs}"
  NAT = "${var.NAT}"
  private_cidrs = "${var.private_cidrs}"
}


module "App" {
  source = "./compute"
  instance_name = "App"
  public = "${module.network.publicids [0]}"
  vpc  = "${module.network.vpcid}"
  elb = "${module.Loadbalancer.elb-name}"
  private = "${module.network.privatecids [0]}"

  }


module "Loadbalancer" {
  source = "./lb"
  server = "${module.App.App-id[0]}"
  subnets = "${module.network.publicids [0]}"
  elb-vpc = "${module.network.vpcid}"

}
