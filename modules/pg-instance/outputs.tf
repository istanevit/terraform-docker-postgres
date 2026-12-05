output "connect_cmd" {
  value = "psql -h localhost -p ${var.port} -U postgres"
}

output "volume_name" {
  value = docker_volume.data.name
}
