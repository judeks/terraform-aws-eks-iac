module "ec2_instance_public" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.4.1"
  name = "Bastion-Host-${local.name}"
  ami = data.aws_ami.amzlinux2_kernel6.id
  instance_type = var.instance_type
  subnet_id     = module.vpc.public_subnets[0]
  tags =  local.tags
  vpc_security_group_ids = [module.sg_bastion_public.id]
}