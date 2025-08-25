locals {
    tag_suffix = "${var.project}-${var.stage}"
}

resource "scp_block_storage" "bs" {
  name               = var.name
  storage_size_gb    = var.size
  encrypt_enable     = (var.shared_type == "DEDICATED" && var.encrypt_enable) ? true : false
  product_name       = var.product_name
  shared_type        = var.shared_type
  virtual_server_ids = var.vms_id
  tags               = var.tags
}
