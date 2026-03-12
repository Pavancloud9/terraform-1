variable "project_name" {
    default = "expense"
}

variable "environment" {
    default = "dev"
}

variable "component" {
    default = "backend"
}

variable "common_tags" {
    type = map
    default = {
        project_name = "expense"
        environment = "dev"
    }
}