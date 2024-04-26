variable "sg-id" {
  description = "SG ID for Application Load Balancer"
  type = string
}

variable "subnets" {
    description = "subnets for ALB"
    type = list(string)
  
}

variable "vpc_id" {
  description = "VPC ID for ALB"
  type = string
}

variable "instances" {
    description = "Instance ID for target group attachment"
    type = list(string)
  
}