variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.1.0.0/16"
}

variable "ssh_cidr_blocks" {
  description = "CIDR ranges allowed to reach SSH (port 22). Empty means SSH is closed."
  type        = list(string)
  default     = []

  validation {
    condition     = !contains(var.ssh_cidr_blocks, "0.0.0.0/0") && !contains(var.ssh_cidr_blocks, "::/0")
    error_message = "Opening SSH to the whole internet is not allowed; use a narrower range such as your IP/32."
  }
}
