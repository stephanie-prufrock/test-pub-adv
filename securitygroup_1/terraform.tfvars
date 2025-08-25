vpc_id = "$vpc.results.vpc_id.value"
project = "gitops"
security_groups = {
  "common" = {
    "enable_logging" = false,
    "description" = "VM common security group",
    "ingresses" = [
      {
        "dst_ip_prefixes" = [
          "0.0.0.0/0"
        ],
        "protocol" = "tcp",
        "dst_port_ranges" = [
          "80",
          "443"
        ],
        "description" = "allow http(s) inbound traffic"
      }
    ],
    "egresses" = [
      {
        "dst_ip_prefixes" = [
          "0.0.0.0/0"
        ],
        "protocol" = "tcp",
        "dst_port_ranges" = [
          "80",
          "443"
        ],
        "description" = "allow http(s) outbound traffic"
      }
    ]
  }
}
stage = "dev"
description = "demo security group"
region = "KR-WEST-1"
region_code = "kr"
tags = {
  "createdBy" = "gitops"
}
