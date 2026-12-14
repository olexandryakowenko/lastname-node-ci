resource "local_file" "ansible_inventory" {
  filename = "${path.module}/inventory.ini"
  content = join("\n", concat(
    ["[servers]"],
    [for server in var.servers : "${server.name} ansible_host=${server.ip}"],
    [""]
  ))
}
