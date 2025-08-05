output "attached_disk_ids" {
  value = [for disk in azurerm_managed_disk.data_disk : disk.id]
}
