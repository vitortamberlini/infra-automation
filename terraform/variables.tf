variable "servers" {
  description = "Managed servers (name and IP)"
  type = list(object({
    name = string
    ip   = string
  }))
  default = [
    { name = "srv01", ip = "10.0.0.11" },
    { name = "srv02", ip = "10.0.0.12" },
  ]
}

variable "ssh_user" {
  description = "User used by Ansible"
  type        = string
  default     = "ansible"
}
