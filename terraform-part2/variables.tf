variable "aws_region" {
  default = "ap-south-1"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "key_name" {
  default = "terraform-flask-express"
}

variable "github_repo" {
  default = "https://github.com/MarutiBurungale2806/flaskp.git"
}

variable "vpc_id" {
  default = "vpc-0962475cae0a3cc51"
}

variable "subnet_id" {
  default = "subnet-00320a8ae5f334440"
}