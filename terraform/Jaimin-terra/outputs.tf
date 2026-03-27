#### main. outputs.tf#####
output "LB" {
  value = "${module.Loadbalancer.elb_dns_name}"
}

output "VPC-id" {
  value = "${module.network.vpcid}"
  }

output "Bastion-Server" {
    value = "${module.App.Bation}"
}