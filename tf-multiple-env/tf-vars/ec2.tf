resource "aws_instance" "practice_server" {
  ami                    = "ami-0220d79f3f480ecf5"
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.practice_sg_ec2.id]
  # count = 3
  count = length(var.ec2_instances)

  tags = merge(
    var.common_tags,   
  {
    Name = "${var.project_name}-${var.environment}-${var.ec2_instances[count.index]}"
  }
  )
}

resource "aws_security_group" "practice_sg_ec2" {
  name        = "${var.project_name}-${var.environment}"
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
      Name = "${var.project_name}-${var.environment}"
  }
}

