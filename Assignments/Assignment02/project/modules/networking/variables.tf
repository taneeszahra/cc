
variable "vpc_id" {
  description = "ID of the main VPC"
  type        = string
}

variable "default_route_table_id" {
  description = "ID of the VPC default route table"
  type        = string
}

variable "subnet_cidr_block" {
  description = "CIDR block for the public subnet"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for the subnet"
  type        = string
}

variable "env_prefix" {
  description = "Prefix used for resource names"
  type        = string
}
