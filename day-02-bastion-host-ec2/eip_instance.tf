resource "aws_eip" "eip_bastion" {
  instance = module.ec2_instance_public.id
  domain   = "vpc"
  tags     = local.tags
  # depend ec2-instance and vpc
  depends_on = [
    module.ec2_instance_public,
    module.vpc
  ]
}
