variable "location" {}
variable "rg_name" {}
variable "subnet_id" {
type = string
}
variable "storage_account_uri" {}
variable "linux_vm_names" {
  type = list(string)
}
variable "private_key_path" {
  description = "Path to the private SSH key used for remote exec"
  type        = string
}
variable "prefix" {
  description = "Prefix for naming resources"
  type        = string
}
