variable "ec2_transit_gateway_peering_attachments_lookup" {
  description = <<EOT
Map of ec2_transit_gateway_peering_attachments_lookup, attributes below
Optional:
    - region
    - filter (block):
        - name (required)
        - values (required)
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    region = optional(string)
    filter = optional(list(object({
      name   = string
      values = set(string)
    })))
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
}

