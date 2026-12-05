output "connect_cmds" {
  value = { for k, m in module.pg : k => m.connect_cmd }
}
