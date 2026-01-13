variable "instance_type" {
  type        = string
  description = "EC2 instance type for the web server"
  default     = "t3.micro"
}

variable "ami_id" {
  type        = string
  default     = "ami-09c813fb71547fc4f"
}

variable "instance" {
  
  default = ["mongo" , "frontend" ,"backend"]

}

variable "ec2_tags" {
  
  default = {
    Name = "mongodb"
}
}
# variable "ec2_tags" {
#     type = map(string)
#     default = {
#         Name = "mongodb"
#         Purpose = "variables-demo"
#     }
# }

variable "sg_name" {
  
  default     = "allow-everything"
}


variable "sg_description" {
  
  default     = "Allow all traffic"
}

variable "from_port" {
  
  default     = 0
}

variable "to_port" {
  
  default     = 0
}


variable "sg_cidr_blocks" {
  
  default     = ["0.0.0.0/0"]
}

variable "sg_tag" {
  
  default = {
    Name= "allow everything"
}

}

variable "common_tags" {
  
  default = {
    description = "roboshop"
    
  }
}