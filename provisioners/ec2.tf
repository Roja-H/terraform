resource "aws_instance" "roboshop" {
  ami           = var.ami_id
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.allow_everything.id ]#refer resource security

  tags =  var.ec2_tags
   provisioner "local-exec" {
    command = "echo The server's IP address is ${self.private_ip} " #tthis prints in gitbash
  }

  provisioner "local-exec" {
    command = "${self.public_ip} > inventory " # new file inventory creates and prints public ip
    on_failure = continue  # even if error comes here it continues
  }

  provisioner "local-exec" {
    command = "echo the server is destroyed"
    when    = destroy  #this will destroy only  when we do terraform destroy it prints 
  }

  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = self.public_ip
  }

   provisioner "remote-exec" {
    inline = [
      "sudo dnf install nginx -y",
      "sudo systemctl start nginx",
    ]
  }

  provisioner "remote-exec" {
    when = destroy
    inline = [
      "sudo systemctl stop nginx",
    ]
  }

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


