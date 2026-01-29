terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # --- NEW BACKEND BLOCK ---
  backend "s3" {
    bucket         = "terrabucketkoni"  # <--- PASTE YOUR BUCKET NAME
    key            = "dev/terraform.tfstate"      # The folder path inside the bucket
    region         = "ap-south-2"
    dynamodb_table = "terraform-locks"            # The table we just created
    encrypt        = true
  }
}# 1. Provider (Keep the chef)
provider "aws" {
  region = "ap-south-2"
}

# 2. Data Source (Keep the search engine)
data "aws_ami" "amazon_linux_23" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

# 3. THE MODULE CALL (The new way!)
module "my_webserver_module" {
  # Where is the code?
  source = "./modules/webserver"

  # Passing the inputs (filling the blanks)
  ami_id        = data.aws_ami.amazon_linux_23.id
  instance_type = var.server_type
  server_name   = var.server_name
  key_name      = "Redhat" # <--- PUT YOUR KEY NAME HERE AGAIN
}

