resource "aws_instance" "roboshop" {
  count = length(var.instance)
  ami           = var.ami_id
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.allow_everything.id ]#refer resource security

  tags =  merge(
    var.common_tags,
    {
      Name= "${var.project}-${var.instance[count.index]}-${var.environment}"
    }
  )

}

  


resource "aws_security_group" "allow_everything" {
  name        = "${var.project}-${var.sg_name}-${var.environment}" #name of security group 
  description = var.sg_description
  
  ingress {
    from_port        = var.from_port
    to_port          = var.to_port
    protocol         = "-1" #indicated all traffic
    cidr_blocks      = var.sg_cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }

  egress {
    from_port        = var.from_port
    to_port          = var.to_port
    protocol         = "-1"
    cidr_blocks      = var.sg_cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }


 tags =  merge(
    var.common_tags,
    {
      Name= "${var.project}-${var.sg_tag}${var.environment}"
    }
  )

}

