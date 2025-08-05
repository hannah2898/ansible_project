output "db_name" {
  value = azurerm_postgresql_flexible_server_database.defaultdb.name
}


output "db_server" {
  value = azurerm_postgresql_flexible_server.n01626469-pgsql.fqdn
}

output "db_password" {
 value     = random_password.postgres_pwd.result
 sensitive = true
}
