 data "aws_ami" "roboshop" {
  
  most_recent      = true  #most recent version we are taking in our project
  owners           = ["897729130217"]

  filter {
    name   = "name"
    values = ["roboshop"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

output "instance_id"{
    value = data.aws_ami.roboshop.id
}


# ----> output will be 

# Changes to Outputs:
#   + instance_id = "ami-01189a614046dfd2f"


# data "aws_instance" "roboshop" {
#   instance_id = "i-09eb1d679176706dc"
# }

# output "public_ip" {
#   value = data.aws_instance.roboshop.public_ip
# }


# output : 
# Plan: 0 to add, 0 to change, 2 to destroy.

# Changes to Outputs:
#   + public_ip = "35.174.7.129"
