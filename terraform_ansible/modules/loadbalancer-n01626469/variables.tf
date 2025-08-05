variable "location" {}
variable "rg_name" {}

variable "linux_vm_nic_ids" {
  type = list(string)
  description = "NIC IDs of Linux VMs to attach to backend pool"
}
