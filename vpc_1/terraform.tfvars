name = "demovpc"
project = "gitops"
subnets = {
  "demoPublicSubnet01" = {
    "cidr" = "10.0.1.0/24",
    "type" = "public"
  }
}
enable_igw = true
pips = []
description = "demo vpc"
tags = {
  "createdBy" = "gitops"
}
uplink_type = "INTERNET"
stage = "dev"
enable_flowlog = false
region = "KR-WEST-1"
region_code = "kr"
igw_type = "SHARED"
