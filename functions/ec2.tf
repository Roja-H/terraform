resource "aws_instance" "roboshop" {
  count = length(var.instance)
  ami           = var.ami_id
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.allow_everything.id ]#refer resource security

  tags =  merge(
    var.common_tags,
    {
      Name= var.instance[count.index]
    }
  )

}

  


resource "aws_security_group" "allow_everything" {
  name        = var.sg_name #name of security group 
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


  tags = var.sg_tag  #identify the file in security group by name
  }


