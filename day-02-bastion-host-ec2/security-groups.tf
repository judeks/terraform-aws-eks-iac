module "sg_bastion_public" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "6.0.0"

  name        = "${local.name}-sg-bastion-public"
  description = "security group for SSH access to bastion host"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = {
    ssh = {
      from_port   = 22
      to_port     = 22
      ip_protocol = "tcp"
      # Option A: Allow from a specific IP or internal VPC CIDR
      cidr_ipv4 = "0.0.0.0/0"
      # Option B: Allow from a bastion Security Group instead (comment out cidr_ipv4 if using this)
      # referenced_security_group_id = "sg-0123456789abcdef0"
      description = "SSH access"
    }
    self-all = {
      ip_protocol                  = "-1"
      referenced_security_group_id = "self"
      description                  = "All traffic from members of this SG"
    }
  }

  egress_rules = {
    all = {
      ip_protocol = "-1"
      cidr_ipv4   = "0.0.0.0/0"
    }
  }

    tags = local.tags
}
