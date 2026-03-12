variable "instances" {
    type = map
    default = {
        mysql = "t3.small"
        BE = "t3.micro"
        FE = "t3.micro"
    }
}

variable "zone_id" {
    default = "Z09558231WR4KRF8JZXKD"
}

variable "domain_name" {
    default = "pavancloud5.online"
}