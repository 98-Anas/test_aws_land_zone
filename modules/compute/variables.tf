variable "vpc_id" {
  description = "VPC ID for instances"
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs for instances"
  type        = list(string)
}

variable "prefix" {
  description = "Resource naming prefix"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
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
