
locals {
  final_instances = flatten([
    for instance in var.server_details: [
        for i in range(instance.count):
        {
          key = "${instance.env}-${i+1}",
          name = var.server_name, env = instance.env,instance_type = instance.instance_type 
        }
    ]
  ])

  instance_map = {
    for i in local.final_instances : i.key => i
  }

  agent_map = {
    for i in range(var.agent_detail.count): "agent-${i+1}" => {
      instance_type = var.agent_detail.instance_type 
    }
  }
}