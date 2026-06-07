variable "aws_instance_type" {
    description = "what is type of your instance"
    type = string
    validation {
      condition = var.aws_instance_type == "t2.micro" || var.aws_instance_type == "t2.small" || var.aws_instance_type == "t2.medium"
      error_message = "value must be t2.micro, t2.small or t2.medium"
    }
   

    

    
  
}

// both configuration defined seperately

# variable "root_volume_size"{
#     type = number
#     default = 8

# } 

# variable "roo_volume_type"{
#     type = string
#     default = "gp3"
  
# }


// both configuration defined in single object

variable "ec2_config"{ 
    type = object({
      V_size = number
      V_type = string
    })
    default = {
      V_size = 20
      V_type = "gp3"
    }


    //if default not provided need to provide object value in json as {"V_size":8,"V_type":"gp3"}

    // used to set env variable in machine terminal
    //export TF_VAR_ec2_config='{"V_size":8,"V_type":"gp3"}'
    // export tf_var_aws_instance_type="t2.micro"



} 
  

  
