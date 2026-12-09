variable "fsx_backups" {
  description = <<EOT
Map of fsx_backups, attributes below
Optional:
    - file_system_id
    - region
    - tags
    - tags_all
    - volume_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    file_system_id = optional(string)
    region         = optional(string)
    tags           = optional(map(string))
    tags_all       = optional(map(string))
    volume_id      = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

