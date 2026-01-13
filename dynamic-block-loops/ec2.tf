resource "aws_instance" "roboshop" {
  for_each = var.instance
  ami           = var.ami_id
  instance_type = each.value
  vpc_security_group_ids = [aws_security_group.allow_all.id ]#refer resource security

  tags ={
    Name = each.key 
  
  }
  
}


resource "aws_security_group" "allow_all" {
  name        = var.sg_name #name of security group 
  description = var.sg_description
  
  dynamic "ingress" {
    for_each = var.ingress-details
    content {
      from_port        = ingress.value["from_port"]
      to_port          = ingress.value["to_port"]
      protocol         = "tcp"
      cidr_blocks      = var.sg_cidr_blocks
      ipv6_cidr_blocks = ["::/0"]
    }
  }

  egress {
    from_port        = var.from_port
    to_port          = var.to_port
    protocol         = "-1"
    cidr_blocks      = var.sg_cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }


  tags = var.sg_tags  #identify the file in security group by name
  }


