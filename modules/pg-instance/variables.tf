variable "name" {
  type        = string
  description = "Име на контейнера; volume-ът е <име>-data."
}

variable "image_id" {
  type        = string
  description = "ID на Postgres image-а (идва от root)."
}

variable "port" {
  type        = number
  description = "Порт на хоста."

  validation {
    condition     = var.port >= 1024 && var.port <= 65535
    error_message = "Портът трябва да е между 1024 и 65535."
  }
}

variable "password" {
  type        = string
  sensitive   = true
  description = "Парола на postgres."
}
