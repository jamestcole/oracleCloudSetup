variable "compartment_id" {
  description = "The OCID of the compartment where resources will be created"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "region" {
  description = "OCI region"
  type        = string
  default     = "uk-london-1"
}

variable "availability_domain" {
  description = "Availability domain for resources"
  type        = string
  default     = ""
}

variable "ssh_public_key" {
  description = "SSH public key for compute instances"
  type        = string
  default     = ""
}

variable "db_admin_password" {
  description = "Admin password for database (if using database module)"
  type        = string
  sensitive   = true
  default     = ""
}
