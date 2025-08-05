variable "location" {
  description = "The Azure location/region"
  type        = string
}

variable "rg_name" {
  description = "Name of the resource group"
  type        = string
}
variable "tags" {
  description = "Standard tags to apply"
  type        = map(string)
}
