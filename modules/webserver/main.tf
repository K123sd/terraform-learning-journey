# 1. Security Group (The Firewall)
resource "aws_security_group" "web_sg" {
  name        = "${var.server_name}-sg" # Unique name based on server name
  description = "Allow HTTP and SSH"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 2. EC2 Instance (The Server)
resource "aws_instance" "web" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name
  
  # --- CRITICAL CHANGE ---
  # We use ${path.module} so Terraform looks inside the MODULE folder,
  # not the root folder, for the script.
  user_data = file("${path.module}/install_apache.sh")

  vpc_security_group_ids = [aws_security_group.web_sg.id]

  tags = {
    Name = var.server_name
  }
}

