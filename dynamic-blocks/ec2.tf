resource "aws_instance" "practice_server" {
  ami                    = "ami-0220d79f3f480ecf5"
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.practice_sg_ec2.id]

  tags = {
      project = "expense"
      environment = "dev"
      Name = "expense-dev-ec2"
}
}

resource "aws_security_group" "practice_sg_ec2" {
  name        = "practice_sg_ec2"
  description = "practice_sg_ec2"
 
    dynamic "ingress" {
      for_each = var.ingress_ports
      content { 
        from_port   = ingress.value["from_port"]
        to_port     = ingress.value["to_port"]
        protocol    = ingress.value["protocol"]
        cidr_blocks = ingress.value["cidr_blocks"]
      }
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

