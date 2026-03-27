#### loadbalancer outputs.tf ####

output "elb_dns_name" {
  value = "${aws_elb.aa_elb.dns_name}"
}

output "elb-dns-id" {
  value = "${aws_elb.aa_elb.zone_id}"
}

output "elb-name" {
  value = "${aws_elb.aa_elb.name}"
}