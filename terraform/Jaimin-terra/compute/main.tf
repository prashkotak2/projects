data "template_file" "userdata" {
    template = "${file("${path.module}/userdata.tpl")}"
}
data "aws_availability_zones" "available" {}

resource "aws_instance" "automation" {
  ami = "ami-035b3c7efe6d061d5"
  instance_type = "t2.micro"
  subnet_id = "${var.public}"
  vpc_security_group_ids = ["${aws_security_group.public_sg.id}"]
  user_data = "${data.template_file.userdata.rendered}"
  tags = {
     Name = "Bastion"
  }
}


resource "aws_eip" "ip" {
  instance = "${aws_instance.automation.id}"
}

resource "aws_security_group" "public_sg" {
  name = "public_sg"
  description = "public security group"
  vpc_id = "${var.vpc}"

  ingress {
    from_port = 0
    to_port = 0
    protocol = -1
    cidr_blocks = ["10.0.0.0/16"]
  }

    egress {
    from_port = 0
    to_port = 0
    protocol = -1
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "private_sg" {
  name = "private_sg"
  description = "private security group"
  vpc_id = "${var.vpc}"

  ingress {
    from_port = 0
    to_port = 0
    protocol = -1
    cidr_blocks = ["10.0.0.0/16"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = -1
    cidr_blocks = ["0.0.0.0/0"]
  }
}

############## Auto Scaling ######################

resource "aws_launch_configuration" "launch" {
  name          = "AutoScaling"
  image_id      = "ami-035b3c7efe6d061d5"
  instance_type = "t2.micro"
  security_groups = ["${aws_security_group.private_sg.id}"]
  user_data = "${data.template_file.userdata.rendered}"

  }


resource "aws_autoscaling_group" "asg" {
  launch_configuration = "${aws_launch_configuration.launch.id}"
  force_delete = true
  vpc_zone_identifier = ["${var.private}"]
  health_check_type = "ELB"
  load_balancers = ["${var.elb}"]
  tag  {
    key = "Name"
    propagate_at_launch = true
    value = "App"
  }
  max_size = 5
  min_size = 1
}