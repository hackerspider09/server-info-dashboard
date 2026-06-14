
# ***** deployment target
module "deployment_target" {
  source  = "terraform-aws-modules/ec2-instance/aws"

  for_each = local.instance_map

  name = "${each.value.name}-${each.key}"

  ami = var.ami_id
  instance_type = each.value.instance_type
  subnet_id     = var.sn_id
  vpc_security_group_ids = var.sg_ids

  user_data = templatefile("${path.module}/install_setup_tentacle.sh.tpl",
    {
      target_name = "${each.value.name}-${each.key}",
      api_key = var.octo_api_key,
      env = "${each.value.env}",
      space_name = var.octo_space,
      role_name = var.octo_target_tag
    }
  )

  tags = {
    Terraform   = "true"
    Environment = each.value.env
  }
}


# ********* azure agent
module "azure_agent" {
  source  = "terraform-aws-modules/ec2-instance/aws"

  for_each = local.agent_map

  name = "az-${each.key}"

  ami = var.ami_id
  instance_type = each.value.instance_type
  subnet_id     = var.sn_id
  vpc_security_group_ids = var.sg_ids

  user_data = templatefile("${path.module}/install_setup_agent.sh.tpl",
    {
      az_token = var.az_token,
      agent_name = "az-${each.key}"
    }
  )

  tags = {
    Terraform   = "true"
    Agent = each.key
  }
}
 