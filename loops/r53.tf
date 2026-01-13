resource "aws_route53_record" "www" {
  count = 3
  zone_id = var.zoneid
  name    = "${var.instance[count.index]}.${var.domain_name}"
  type    = "A"
  ttl     = 1
  #records = [var.instance[count.index].private_ip] this wont work 
  records = [aws_instance.roboshop[count.index].private_ip]
  allow_overwrite = true
}
