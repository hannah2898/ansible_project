variable "location" {}
variable "rg_name" {}
variable "subnet_id" {
  type        = string
  description = "ID of the delegated subnet for PostgreSQL Flexible Server"
}
