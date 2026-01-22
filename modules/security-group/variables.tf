variable "name" {
  type        = string
  description = "Security group name"
}

variable "ssh_cidr" {
  type        = string
  description = "CIDR for SSH access"
}
