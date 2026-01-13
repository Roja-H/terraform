locals {
  resource_name = "${var.instance_name}-${var.component}"  #this is expression

  tags = merge( # this is a function
    var.common-file,  
    var.tags
    )
}

output "instance_info"{
    value = local.resource_name
}

output "tags-info"{
    value = local.tags
}



# ---> output:
# Changes to Outputs:
#   + instance_info = "Roboshop-cart"
#   + tags-info     = {
#       + Name    = "hey merge"
#       + project = "roboshop"
#     }

