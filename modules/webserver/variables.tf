variable "ami_id" {
  description = "The AMI ID to deploy"
  type        = string
}

variable "instance_type" {
  description = "The size of the instance"
  type        = string
  default     = "t3.micro"
}

variable "server_name" {
  description = "The name tag for the server"
  type        = string
}

variable "key_name" {
  description = "The AWS Key Pair name"
  type        = string
}

