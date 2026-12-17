terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Uses AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY, and AWS_REGION from your shell
provider "aws" {}

# Automatically find the latest Ubuntu 24.04 LTS AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical (official Ubuntu publisher)

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

# Provision the EC2 instance
resource "aws_instance" "fdp_web_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"

  tags = {
    Name        = "FDP-DevOps-EC2-manju"
    Environment = "Training"
  }
}

# Print the public IP and Instance ID after creation
output "ec2_instance_id" {
  value = aws_instance.fdp_web_server.id
}

output "ec2_public_ip" {
  value = aws_instance.fdp_web_server.public_ip
}
EOF
