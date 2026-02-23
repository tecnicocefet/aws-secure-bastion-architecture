output "bastion_public_ip" {
  value = module.compute.bastion_public_ip
}

output "private_instance_ip" {
  value = module.compute.private_instance_ip
}