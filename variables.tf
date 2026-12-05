variable "pg_version" {
  type    = string
  default = "19"
}

variable "instances" {
  type = map(object({
    port    = number
    enabled = bool
  }))
}

variable "name_prefix" {
  type    = string
  default = "tf"
}

variable "pg_password" {
  type      = string
  sensitive = true
}
