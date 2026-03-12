resource "aws_instance" "practice_server" {
  ami                    = "ami-0220d79f3f480ecf5"
  instance_type          = lookup(var.instance_type, terraform.workspace)
  vpc_security_group_ids = [aws_security_group.practice_sg_ec2.id]

  tags = {
      Name = "expense-ec2-${terraform.workspace}"
}
}

resource "aws_security_group" "practice_sg_ec2" {
  name        = "practice_sg_ec2-${terraform.workspace}"
  description = "practice_sg_ec2"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"] # Allows all outbound traffic
  }

  tags = {
      project = "expense"
      environment = "dev"
      Name = "expense-dev-ec2-sg"
  }
}