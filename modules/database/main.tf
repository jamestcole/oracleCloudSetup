# Create Autonomous Database (Always Free tier)
resource "oci_database_autonomous_database" "main" {
  compartment_id           = var.compartment_id
  db_name                  = "${var.environment}db"
  display_name             = "${var.environment}-autonomous-db"
  admin_password           = var.db_admin_password
  cpu_core_count           = 1
  data_storage_size_in_tbs = 1
  db_version               = "19c"
  is_auto_scaling_enabled  = false
  is_free_tier             = true
  license_model            = "LICENSE_INCLUDED"
}
