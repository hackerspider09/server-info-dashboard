
# output "generated_instances" {
#   value = local.final_instances
# }


output "server-ips" {
  value = {
    for k,v in module.ec2_instance : "${var.server_name}-${k}" => v.public_ip
  }
}