variable "ami_id" {
    type = string
    default = "ami-0220d79f3f480ecf5"
    description = "This is RHEL9 AMI ID"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
}

variable "ec2_tags" {
    type = map
    default = {
        environment = "dev"
        project_name = "expense"
        Name = "dev-expense-variables"
    }
}

variable "from_port" {
    type = number
    default = 22
}

variable "to_port" { 
    type = number
    default = 22
}

variable  "cidr_blocks" {
    default = ["0.0.0.0/0"]
}

variable "sg_tagss" {
    type = map
    default = {
        environment = "dev"
        project_name = "expense"
        Name = "variables-sg_tags"
    }
}