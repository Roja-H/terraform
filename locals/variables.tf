variable "instance_name" {
  
  default     = "Roboshop"
}

variable "ami_id" {
  
  default     = "ami-09c813fb71547fc4f"
}

variable "component"{

default = "cart"
}

variable "common-file"{

default ={

project = "roboshop"
}
}

variable "tags"{
    default ={
        Name= "hey merge"
}
}


# variable "information"{  # we cannot use variable under variables this gets error soo use locals
#     default = "${var.instance_type}.${var.component}"
# }