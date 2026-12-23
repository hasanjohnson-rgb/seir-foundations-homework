output "database_identifier" {
  value = aws_db_instance.database.identifier
}

output "database_endpoint" {
  value = aws_db_instance.database.endpoint
}

output "database_engine" {
  value = aws_db_instance.database.engine
}

output "database_instance_class" {
  value = aws_db_instance.database.instance_class
}

output "database_port" {
  value = aws_db_instance.database.port
}
