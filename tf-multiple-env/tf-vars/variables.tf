variable "project_name" {
    default = "expense"
}

variable "environment" {
    
}

variable "ec2_instances" {
    type = list
    default = ["mysql","backend","frontend"]
}

variable "zone_id" {
    type = string
    default = "Z09558231WR4KRF8JZXKD"
}

variable "domain_name" {
    type = string
    default = "pavancloud5.online"
}

variable "common_tags" {
    type = map
    default = {
        project = "expense"  
    }
}