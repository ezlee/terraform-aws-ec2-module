# Example Terraform configuration for multiple EC2 instances.
# This is a placeholder file for defining an example usage of the EC2 module.

provider "aws" {
  region = "us-east-1"
}

module "ec2_instances" {
  source = "../../modules/ec2"

  instances = {
    app_server = {
      ami           = "ami-0c55b159cbfafe1f0"
      instance_type = "t3.medium"
      name          = "app-server"
    }
    db_server = {
      ami           = "ami-0c55b159cbfafe1f0"
      instance_type = "t3.medium"
      name          = "db-server"
    }
  }

  default_ami           = "ami-0c55b159cbfafe1f0"
  default_instance_type = "t2.micro"
}