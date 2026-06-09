locals {
  context = {
    environment = "dev"
    project     = "DevOps"
    owner       = "SRE Team"
  }


  default_tags = {
    project     = local.context.project
    environment = local.context.environment
    owner       = local.context.owner
  }

  resource_tags = merge(local.default_tags, var.resource_tags)
}