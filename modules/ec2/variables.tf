# Variables for EC2 module.
# This is a placeholder file for defining input variables.

variable "instances" {
  description = "A map of instances to create. Each instance key should be unique."
  type        = map(object({
    ami                = string
    instance_type      = string
    key_name           = optional(string)
    security_group_ids = optional(list(string))
    subnet_id          = optional(string)
    name               = optional(string)
  }))
}

variable "default_ami" {
  description = "Default AMI to use if not provided in instances map."
  type        = string
  default     = "ami-12345678"
}

variable "default_instance_type" {
  description = "Default instance type to use if not provided in instances map."
  type        = string
  default     = "t2.micro"
}