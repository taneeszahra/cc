
variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "env_prefix" {
  description = "Prefix used for security group names"
  type        = string
}

variable "my_ip" {
  description = "Public IP address of the Codespace with /32"
  type        = string
}
