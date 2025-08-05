variable "location" {}
variable "rg_name" {}

variable "vm_ids" {
  type = list(string)
  description = "List of VM IDs to attach disks to"
}
