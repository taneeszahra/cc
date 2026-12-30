
# Automatically detect the public IP address
data "http" "my_ip" {
  url = "https://icanhazip.com"
}

locals {
  # Add /32 to allow SSH only from this IP
  my_ip = "${chomp(data.http.my_ip.response_body)}/32"

  # Common tags for all AWS resources
  common_tags = {
    Environment = var.env_prefix
    Project     = "Assignment-2"
    ManagedBy   = "Terraform"
  }

  # Backend server configuration
  backend_servers = var.backend_servers
}
