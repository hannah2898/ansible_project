variable "location" {}
variable "rg_name" {}
variable "subnet_id" {
  description = "ID of the delegated subnet"
  type        = string
}

variable "postgres_subnet" {
  description = "The delegated subnet ID for PostgreSQL Flexible Server"
  type        = string
}
#variable "private_dns_zone_id" {
 # description = "Private DNS Zone ID for PostgreSQL"
 # type        = string
#}
