variable "aws_region" {
  default = "ap-south-1"
}

variable "ami_id" {
  default = "ami-0f918f7e67a3323f0" # Ubuntu 24.04 LTS (Mumbai)
}

variable "instance_type" {
  default = "t3.micro"
}

variable "key_name" {
  description = "EC2 Key Pair Name"
}

variable "public_key_path" {
  description = "Path to public SSH key"
}