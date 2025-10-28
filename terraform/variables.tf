variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for the region (Ubuntu 22.04 LTS example). Update as needed."
  type        = string
  default     = "ami-0a6a1c2b5e0b1b3c4" # <-- Update to valid Ubuntu AMI for your region
}

variable "public_key_path" {
  description = "Path to the public SSH key to upload to AWS"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}
