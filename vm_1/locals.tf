locals {
  tag_suffix = "${var.project}-${var.stage}"
}

resource "random_password" "password" {
  count            = length(var.admin_password) > 0 ? 0 : 1
  length           = 12
  min_numeric      = 2
  min_lower        = 1
  min_special      = 1
  special          = true
  override_special = "@$!%*#?&"
}

