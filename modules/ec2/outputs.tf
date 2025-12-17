# Outputs for EC2 module.
# This is a placeholder file for defining output values.
output "instance_ids" {
  description = "IDs of the created EC2 instances."
  value       = [for instance in aws_instance.this : instance.id]
}

output "public_ips" {
  description = "Public IP addresses of the created instances."
  value       = [for instance in aws_instance.this : instance.public_ip]
}

output "private_ips" {
  description = "Private IP addresses of the created instances."
  value       = [for instance in aws_instance.this : instance.private_ip]
}