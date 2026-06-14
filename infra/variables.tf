variable "region" {
  type = string
  default = "us-east-1"
}

variable "ami_id" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "sn_id" {
  type = string
}

variable "sg_ids" {
  type = list(string)
}

variable "server_name" {
  type = string
}

variable "server_details" {
  type = list(object({
    env           = string
    count         = number
    instance_type = string
  }))
}


# octopus
variable "octo_api_key" {
  type = string
  sensitive = true
}

variable "octo_space" {
  type = string
}

variable "octo_target_tag" {
  type = string
}

variable "agent_detail" {
  type = map(string)
}

variable "az_token" {
  type = string
  sensitive = true
}