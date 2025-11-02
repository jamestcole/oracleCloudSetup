# Create IAM Group
resource "oci_identity_group" "developers" {
  compartment_id = var.tenancy_ocid
  name           = "developers"
  description    = "Group for developers"
}

# Create IAM Policy
resource "oci_identity_policy" "developer_policy" {
  compartment_id = var.compartment_id
  name           = "developer-policy"
  description    = "Policy for developers"
  
  statements = [
    "Allow group developers to manage compute-instances in compartment id ${var.compartment_id}",
    "Allow group developers to use virtual-network-family in compartment id ${var.compartment_id}"
  ]
}
