name = "bastion01-data"
project = "gitops"
encrypt_enable = true
stage = "dev"
size = 50
shared_type = "DEDICATED"
region = "KR-WEST-1"
product_name = "SSD"
region_code = "kr"
vms_id = [
  "$simplevm.results.vm_id.value"
]
tags = {
  "createdBy" = "gitops"
}
