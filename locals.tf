locals {
  network_name = "${var.name_prefix}-network"
  subnet_name  = "${var.name_prefix}-subnet"
  sa_name      = "${var.name_prefix}-sa"
  vm_name      = var.vm_name != null ? var.vm_name : "${var.name_prefix}-vm"
  bucket_name  = var.bucket_name != null ? var.bucket_name : "${var.name_prefix}-bucket-${lower(random_string.suffix.result)}"
}
