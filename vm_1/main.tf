# Find OS Image
data "scp_standard_image" "image" {
  count         = length(var.image_id) == 0 ? 1 : 0
  service_group = "COMPUTE"
  service       = substr(var.server_type, 0, 1) == "s" ? "Virtual Server" : substr(var.server_type, 0, 1) == "g" ? "GPU Server" : null
  region        = var.region

  filter {
    name      = "category"
    values    = ["OS"]
  }
  filter {
    name      = "image_type"
    values    = ["STANDARD"]
  }
  filter {
    name      = "image_name"
    use_regex = true
    values    = [var.os.version]
  }
  filter {
    name   = "os_type"
    use_regex = true
    values = [upper(var.os.type)]
  }
}

# Virtaul Server
resource "scp_virtual_server" "vm" {
  image_id = length(var.image_id) == 0 ? data.scp_standard_image.image[0].id : var.image_id

  virtual_server_name = var.name
  server_type         = var.server_type

  anti_affinity     = var.anti_affinity
  delete_protection = var.delete_protection
  contract_discount = var.contract_discount

  os_storage_name      = length(var.os_storage.name) > 0 ? var.os_storage.name : var.name
  os_storage_size_gb   = var.os_storage.storage_size_gb
  os_storage_encrypted = var.os_storage.encrypted

  initial_script_content = var.userdata
  
  key_pair_id    = var.key_pair_id
  admin_account  = var.admin_account
  admin_password = length(var.admin_password) > 0 ? var.admin_password : random_password.password[0].result

  vpc_id              = var.vpc_id
  subnet_id           = var.subnet_id
  internal_ip_address = var.static_ipv4
  nat_enabled         = var.public_ip_enable.enabled
  public_ip_id        = length(var.public_ip_enable.public_ip_id) > 0 ? var.public_ip_enable.public_ip_id : ""

  # Security-Group id list
  security_group_ids = var.security_groups_id
  use_dns            = var.use_dns

  state              = "RUNNING"

  provisioner "local-exec" {
    command = "sleep 5s"
  }

  dynamic "local_subnet" {
    for_each = var.local_subnets
    content {
      subnet_id = local_subnet.value.subnet_id
      ipv4      = local_subnet.value.ipv4
    }
  }

  lifecycle {
    ignore_changes = [
      admin_password,
      external_storage,
      placement_group_id
    ]
  }

  tags = var.tags
}
