data "aws_ami" "join_devops" {
  most_recent = true
  owners   = ["973714476881"]

  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

output "join_devops_ami_id" {
    value = data.aws_ami.join_devops.id
}

data "aws_vpc" "default_vpc" {
  default = true
}

output "default_vpc_id" {
    value = data.aws_vpc.default_vpc.id
}