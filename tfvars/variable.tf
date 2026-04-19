variable "ami_id"{
    type = string
    default = "ami-0220d79f3f480ecf5"
}

variable "comman_tags" {
    default = {
        project = "roboshop"
        Terraform = "true"
    }
  
}

variable "project" {
    default = "roboshop"
  
}

variable "environment" {
    type = string
  
}

variable "instance_type"{
    type = string
    default = "t3.micro"
}

# variable "tags" {
#     type = map
#     default = {
#     Name = "Balu"
#     Terraform = "true"
#     }
# }

# variable "sg_name" {
#     type = string
#     default = "allow_all"
# }

variable "egress_from_port" {
    type = number
    default = "0"
  
}

variable "egress_to_port" {
    type = number
    default = "0"
  
}

variable "cidr_blocks" {
    type = list
    default = ["0.0.0.0/0"]
  
}

variable "ingress_from_port" {
    type = number
    default = "0"
  
}

variable "ingress_to_port" {
    type = number
    default = "0"
  
}