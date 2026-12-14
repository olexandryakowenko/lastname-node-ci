variable "servers" {
  description = "List of virtual servers to write into the Ansible inventory."
  type = list(object({
    name = string
    ip   = string
  }))

  default = [
    { name = "web-01", ip = "192.0.2.10" },
    { name = "app-01", ip = "192.0.2.20" },
    { name = "db-01",  ip = "192.0.2.30" }
  ]

  validation {
    condition     = length(var.servers) > 0 && length(distinct([for server in var.servers : server.name])) == length(var.servers)
    error_message = "Provide at least one server and use a unique name for each server."
  }
}
