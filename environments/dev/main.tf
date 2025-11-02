terraform {
  required_providers {
    oci = {
      source = "oracle/oci"
    }
  }
}

provider "oci" {
  config_file_profile = "DEFAULT"
}

# Use networking module
module "networking" {
  source = "../../modules/networking"
  
  compartment_id = var.compartment_id
  environment    = "dev"
}

# Use compute module
module "compute" {
  source = "../../modules/compute"
  
  compartment_id = var.compartment_id
  subnet_id      = module.networking.public_subnet_id
  environment    = "dev"
}
