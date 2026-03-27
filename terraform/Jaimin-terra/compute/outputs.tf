####### compute outputs.tf ######

output "App-id" {
  value = "${aws_instance.automation.*.id}"
}

output "sg" {
  value = "${aws_security_group.public_sg.id}"
}

output "Bation" {
  value = "${aws_eip.ip.public_ip}"
}