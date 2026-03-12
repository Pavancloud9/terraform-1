resource "aws_instance" "practice_server" {
  ami                    = "ami-0220d79f3f480ecf5"
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.practice_sg_ec2.id]

  tags = {
      project = "expense"
      environment = "dev"
      Name = "expense-dev-ec2"
}

  provisioner "local-exec" {
    command = "echo ${self.private_ip} > inventory"
  }

  connection {
    type      = "ssh"
    user      = "ec2-user"
    password  = "DevOps321"
    host      = self.public_ip 
  }

  provisioner "remote-exec" {
    inline = [
      "sudo dnf install nginx -y",
      "sudo systemctl start nginx",
      "sudo systemctl enable nginx",
    ]
  }
}

resource "aws_security_group" "practice_sg_ec2" {
  name        = "practice_sg_ec2"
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

