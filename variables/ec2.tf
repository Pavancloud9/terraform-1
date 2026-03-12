resource "aws_instance" "practice_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.practice_sg_1.id]

  tags= var.ec2_tags
}

resource "aws_security_group" "practice_sg_1" {
  name        = "practice_sg_1"
  description = "practice_sg_1"

  ingress {
    from_port   = var.from_port
    to_port     = var.to_port
    protocol    = "tcp"
    cidr_blocks = var.cidr_blocks
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"] # Allows all outbound traffic
  }

  tags = var.sg_tagss

}