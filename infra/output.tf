
# output "generated_instances" {
#   value = local.final_instances
# }


output "targets-ips" {
  value = {
    for k,v in module.deployment_target : "${var.server_name}-${k}" => v.public_ip
  }
}


# output "agents" {
#   value = local.agent_map
# }
output "agents-ips" {
  value = {
    for k,v in module.azure_agent : "agent-${k}" => v.public_ip
  }
}