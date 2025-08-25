vpc_id = "$vpc.results.vpc_id.value"
name = "bastion01"
subnet_id = "$vpc.results.subnets-id.value.demoPublicSubnet01"
project = "gitops"
stage = "dev"
region = "KR-WEST-1"
region_code = "kr"
server_type = "s1v1m2"
admin_account = "root"
admin_password = "!Cloudtest0"
use_dns = true
description = "bastion server for demo vpc"
contract_discount = "None"
local_subnets = []
userdata = null
static_ipv4 = ""
anti_affinity = false
server_group_id = ""
availabilty_zone = ""
os = {}
security_groups_id = [
  "$securitygroup.results.security_groups-id.value.common"
]
public_ip_enable = {
  "enabled" = true
}
tags = {
  "createdBy" = "gitops"
}
delete_protection = false
key_pair_id = null
os_storage = {}
image_id = ""
