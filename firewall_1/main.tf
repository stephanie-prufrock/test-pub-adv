########## Local Block ##########
locals {
    rules = { for k, v in var.firewalls:
        k => flatten( 
           [[ for rule in try(v.ingresses, []): 
                { 
                    direction = "in"
                    action = try(rule.action, "allow")
                    enabled = try(rule.enabled, "true")
                    src_ip_prefixes = try(rule.src_ip_prefixes, null)
                    dst_ip_prefixes = try(rule.dst_ip_prefixes, null)
                    protocol = try(rule.protocol, "tcp")
                    destination_port_range = try(rule.dst_port_ranges, null)
                    description = try(rule.description, null)
                }
            ], 
            [ for rule in try(v.egresses, []):
                {
                    direction = "out"
                    action = try(rule.action, "allow")
                    enabled = try(rule.enabled, "true")
                    src_ip_prefixes = try(rule.src_ip_prefixes, null)
                    dst_ip_prefixes = try(rule.dst_ip_prefixes, null)
                    protocol = try(rule.protocol, "tcp")
                    destination_port_range = try(rule.dst_port_ranges, null)
                    description = try(rule.description, null)
                }
            ]]
        )
    }
    
  tag_suffix = "${var.project}_${var.stage}_${var.region_code}"
}
########## Local Block ##########


########## Firewall Block ##########
resource "scp_firewall" "main" {
    for_each    = var.firewalls
    vpc_id      = var.vpc_id
    target_id   = each.value.target_id
    enabled     = each.value.enabled
    logging_enabled = each.value.enable_logging
    lifecycle {
          precondition {
              condition = var.vpc_id != null
              error_message = "VPC ID must not be null, Please check vpc_id input variable"
          }
    }
}
########## Firewall Block ##########

########## Firewall Rules Block ##########
resource "scp_firewall_rule" "main" {
    for_each = merge([ for fw_name, fw_rules in local.rules:
                       { for idx, fw_rule in fw_rules:
                            format("%s_%s", idx, fw_name)  => fw_rule }
                ]...)
    firewall_id = scp_firewall.main[split("_",each.key)[1]].id
    direction = upper(each.value.direction)
    action    = upper(each.value.action)
    enabled   = each.value.enabled
    source_addresses_ipv4      = each.value.src_ip_prefixes
    destination_addresses_ipv4 = each.value.dst_ip_prefixes

    dynamic "service" {
      for_each = each.value.destination_port_range
      content {
        type = upper(each.value.protocol)
        value = service.value
      }
    }

    description = "Firewall Rule for ${each.value.direction}-${each.key}"
}
########## Firewall Rules Block ##########
