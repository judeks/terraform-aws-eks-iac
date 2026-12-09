# Define Local Values in Terraform
locals {
  owners = var.owner
  environment = var.environment
  name = "${var.owner}-${var.environment}"
  tags = {
    owners = local.owners
    environment = local.environment
  }
} 