vpc_id = "$vpc.results.vpc_id.value"
project = "gitops"
stage = "dev"
firewalls = {
  "igw" = {
    "target_id" = "$vpc.results.igw_id.value",
    "description" = "internet gateway firewall rules",
    "enabled" = true,
    "enable_logging" = false,
    "ingresses" = [
      {
        "src_ip_prefixes" = [
          "0.0.0.0/0"
        ],
        "dst_ip_prefixes" = [
          "10.0.1.0/24"
        ],
        "protocol" = "tcp",
        "dst_port_ranges" = [
          "22",
          "2202"
        ],
        "description" = "allow ssh inbound traffic"
      }
    ],
    "egresses" = [
      {
        "src_ip_prefixes" = [
          "10.0.1.0/24"
        ],
        "dst_ip_prefixes" = [
          "10.0.2.0/24"
        ],
        "protocol" = "tcp",
        "dst_port_ranges" = [
          "443"
        ],
        "description" = "allow all outbound https traffic"
      }
    ]
  }
}
region = "KR-WEST-1"
region_code = "kr"
