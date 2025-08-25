object_id = "$simplevm.results.vm_id.value"
name = "simplevm1bk"
project = "gitops"
object_type = "INSTANCE"
description = ""
repository = "SD_STORAGE"
retention_period = "2W"
tags = {
  "createdBy" = "gitops"
}
dr_destroy_enabled = false
policy_type = "VMsnapshot"
stage = "dev"
product_names = [
  "VM Image"
]
schedules = [
  {
    "schedule_frequency" = "DAYS",
    "schedule_frequency_detail" = "2",
    "schedule_type" = "INCREMENTAL",
    "start_time" = "00:00:00+09:00"
  },
  {
    "schedule_frequency" = "WEEKLY",
    "schedule_frequency_detail" = "MON",
    "schedule_type" = "INCREMENTAL",
    "start_time" = "01:00:00+09:00"
  },
  {
    "schedule_frequency" = "MONTHLY",
    "schedule_frequency_detail" = "1",
    "schedule_type" = "FULL",
    "start_time" = "02:00:00+09:00"
  }
]
dr_enabled = "N"
incremental_retention_period = "2W"
region = "KR-WEST-1"
dr_region = "KR-EAST-1"
category = "VM"
region_code = "kr"
