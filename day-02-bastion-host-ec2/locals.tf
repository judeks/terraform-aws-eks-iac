# Define Local Values in Terraform
locals {
  owners = var.business_unit
  environment = var.environment
  name = "${var.business_unit}-${var.environment}"
  cluster_name = "eks-cluster-demo"
  tags = {
    owners = local.owners
    environment = local.environment
  }
} 