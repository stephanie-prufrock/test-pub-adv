########## Local Block ##########
locals {
    rules = { for k, v in var.security_groups:
        k => flatten( 
           [[ for rule in try(v.ingresses, []): 
                { 
                    direction = "in"
                    dst_ip_prefixes = try(rule.dst_ip_prefixes, null)
                    protocol = try(rule.protocol, "tcp")
                    destination_port_range = try(rule.dst_port_ranges, null)
                    description = try(rule.description, null)
                }
            ], 
            [ for rule in try(v.egresses, []):
                {
                    direction = "out"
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


########## Security Group Block ##########
resource "scp_security_group" "main" {
    for_each    = var.security_groups
    name        = "${each.key}"
    description = var.description
    vpc_id      = var.vpc_id
    is_loggable = each.value.enable_logging
    lifecycle {
          precondition {
              condition = var.vpc_id != null
              error_message = "VPC ID must not be null, Please check vpc_id input variable"
          }
     }
     tags = var.tags
}
########## Security Group Block ##########

########## Security Group Rules Block ##########
resource "scp_security_group_rule" "main" {
    for_each = merge([ for sg_name, sg_rules in local.rules: 
                       { for idx, sg_rule in sg_rules: 
                            format("%s_%s", idx, sg_name)  => sg_rule }
                ]...)
    security_group_id = scp_security_group.main[split("_",each.key)[1]].id
    direction         = each.value.direction
    description       = "SecurityGroup Rule for ${each.value.direction}-${each.key}"
    addresses_ipv4 = each.value.dst_ip_prefixes

    dynamic "service" {
      for_each = each.value.destination_port_range
      content {
        type = each.value.protocol
        value = service.value
      }
    }
}
########## Security Group Rules Block ##########
