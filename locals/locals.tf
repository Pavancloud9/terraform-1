locals {
  ami_id = data.aws_ami.join_devops.id
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.practice_sg_ec2.id]
  ec2_tags = "${var.project_name}-${var.environment}-${var.component}"
}
