output "linux_fqdns" {
  value = module.vmlinux.linux_fqdns
}

output "windows_fqdn" {
  value = module.vmwindows.win_fqdn
}

output "load_balancer_name" {
  value = module.loadbalancer.loadbalancer_name
}

#output "database_name" {
 # value = module.database.db_name
#}

#output "postgresql_fqdn" {
 # value = module.database.db_server
#}

#output "postgresql_password" {
#  value     = module.database.db_password
 # sensitive = true
#}
#output "postgres_subnet_id" {
#  value = module.network.postgres_subnet_id
#}

output "subnet_id" {
  value = module.network.subnet_id
}

