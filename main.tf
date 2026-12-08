terraform {
  required_version = ">= 1.9"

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
  source   = "git::https://github.com/istanevit/terraform-docker-postgres.git//modules/pg-instance?ref=c2b65755807414e376686bcba863d7201055c3dc" # v1.0.0
  for_each = local.active

  name     = "${var.name_prefix}-${each.key}"
  image_id = docker_image.pg.image_id
  port     = each.value.port
  password = var.pg_password
}
