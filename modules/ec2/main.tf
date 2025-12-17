# Main configuration for EC2 module.
# This is a placeholder file for defining the Terraform configuration.

resource "aws_instance" "this" {
  for_each = var.instances

  ami           = lookup(each.value, "ami", var.default_ami)
  instance_type = lookup(each.value, "instance_type", var.default_instance_type)
  tags          = {
    Name = lookup(each.value, "name", "ec2-instance")
  }

  # Optional: Add key pair
  key_name = lookup(each.value, "key_name", null)

  # Optional: Add security groups
  vpc_security_group_ids = lookup(each.value, "security_group_ids", [])

  # Optional: Subnet ID
  subnet_id = lookup(each.value, "subnet_id", null)
}