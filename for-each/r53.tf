resource "aws_route53_record" "r53_records" {
  for_each = aws_instance.practice_server
  zone_id = var.zone_id
  name    = each.key == "frontend" ? var.domain_name : "${each.key}.${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = each.key == "frontend" ? [each.value.public_ip] : [each.value.private_ip]
}


# mysql.pavancloud5.online
# backend.pavancloud5.online

# variable "instances" {
#     type = map
#     default = {
#         mysql = "t3.small"
#         BE = "t3.micro"
#         FE = "t3.micro"
#     }
# }
