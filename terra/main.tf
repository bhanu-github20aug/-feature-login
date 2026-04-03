# Configure the AWS provider
provider "aws" {
  region  = "us-east-1" # Change to your preferred region
  profile = "KBKEIPL"   # Use your configured AWS CLI profile
}

# Create an EC2 instance
resource "aws_instance" "basic_ec2" {
  ami           = "ami-0c02fb55956c7d316" # Replace with valid AMI ID for your region
  instance_type = "t3.micro"              # Free-tier eligible

  tags = {
    Name = "Basic-Terraform-EC2"
  }
}

