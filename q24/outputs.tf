output "virtual_server_count" {
  description = "Number of virtual server entries used to generate inventory.ini."
  value       = length(var.servers)
}
