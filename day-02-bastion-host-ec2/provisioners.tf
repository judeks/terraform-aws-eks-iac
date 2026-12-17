resource "null_resource" "copy_keys_ec2" {
  depends_on = [ module.ec2_instance_public ]

  # block to connect to EC2 instance
  connection {
    type = "ssh"
    host = aws_eip.eip_bastion.public_ip
    user = "ec2-user"
    password = ""
    private_key = file("private-key/devops-100-key.pem")
  }

  # copies the private/devops-100-key.pem to /tmp/devops-100-key.pem
   provisioner "file" {
     source = "private-key/devops-100-key.pem"
     destination = "/tmp/devops-100-key.pem"
   }
   
   provisioner "remote-exec" {
     inline = [ "sudo chmod 400 /tmp/devops-100-key.pem" ]
   }

   provisioner "local-exec" {
      command = "echo VPC cree a `date` et VPC ID: ${module.vpc.vpc_id} >> vpc-creation.txt"
      working_dir = "local-exec-output"
   }
}