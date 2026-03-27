##### network outputs.tf #####

output "publicids" {
  value = "${aws_subnet.public_subnet.*.id}"
}

output "vpcid" {
  value = "${aws_vpc.custom_vpc.id}"
}

output "privatecids" {
  value = "${aws_subnet.private_subnet.*.id}"
}