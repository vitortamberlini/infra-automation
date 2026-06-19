terraform {
  required_version = ">= 1.0"
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

resource "local_file" "inventory" {
  filename = "${path.module}/../inventory/hosts.ini"
  content = join("\n", concat(
    ["[servers]"],
    [for s in var.servers : "${s.name} ansible_host=${s.ip}"],
    ["", "[servers:vars]", "ansible_user=${var.ssh_user}", ""],
  ))
}
