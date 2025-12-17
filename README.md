# terraform-aws-ec2-module

This repository contains a Terraform module for deploying EC2 instances on AWS.

## Structure

- **modules/ec2**: Contains the primary configuration for the EC2 module.
  - `main.tf`: Core Terraform logic.
  - `variables.tf`: Input variable definitions.
  - `outputs.tf`: Output values.

- **examples/example-multiple-instances**: Demonstrates the usage of the EC2 module to deploy multiple EC2 instances.
  - `main.tf`: Example usage.

- **versions.tf**: Specifies Terraform and provider versions.

- **LICENSE**: License information for the repository.

## Usage

```hcl
module "ec2_instances" {
  source = "../modules/ec2"
  # Define required variables here
}
```

For more information, refer to the examples in the `examples` directory.
