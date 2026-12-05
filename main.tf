terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

locals {
  active = { for k, v in var.instances : k => v if v.enabled }
}

resource "docker_image" "pg" {
  name = "postgres:${var.pg_version}"
}

module "pg" {
  source   = "./modules/pg-instance"
  for_each = local.active

  name     = "${var.name_prefix}-${each.key}"
  image_id = docker_image.pg.image_id
  port     = each.value.port
  password = var.pg_password
}
