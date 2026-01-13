variable "instance_type" {
  type        = string
  description = "EC2 instance type for the web server"
  default     = "t3.micro"
}

variable "environment" {
  default = "prod"
  
}

variable "instance" {
  default ={
    mongo = "t3.micro"
    frontend = "t3.micro"
    hello = "t3.micro"
  }
  #default = ["mongo", "frontend","hello"]
  
}

variable "ami_id" {
  type        = string
  default     = "ami-09c813fb71547fc4f"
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

variable "sg_tags" {
  
  default = {
    Name= "allow everything"
}

}

variable "zoneid" {
  
  default     = "Z018996715R8SPJY6ET7T"
}

variable "domain_name" {
  
  default     = "rojahanumantharaju.site"
}

variable "ingress-details" {
default = [ #list(map)
    {
      from_port = 22
      to_port   = 22
    },
    {
      from_port = 80
      to_port   = 80
    },
    {
      from_port = 8080
      to_port   = 8080
    }
  ]
}