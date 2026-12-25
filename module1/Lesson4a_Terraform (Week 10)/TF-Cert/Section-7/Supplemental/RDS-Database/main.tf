resource "random_password" "database" {
  length  = 24
  special = false
}

resource "aws_security_group" "database" {
  name_prefix = "week10-rds-"
  description = "Isolated Week 10 database"
  vpc_id      = data.aws_vpc.default.id

  tags = {
    Name    = "Week10-RDS-Security-Group"
    Project = "SEIR-Week10"
  }
}

resource "aws_db_subnet_group" "database" {
  name_prefix = "week10-rds-"
  subnet_ids  = slice(sort(data.aws_subnets.default.ids), 0, 2)

  tags = {
    Name    = "Week10-RDS-Subnet-Group"
    Project = "SEIR-Week10"
  }
}

resource "aws_db_instance" "database" {
  identifier_prefix        = "week10-db-"
  engine                   = "mysql"
  engine_version           = var.mysql_version
  engine_lifecycle_support = "open-source-rds-extended-support-disabled"
  instance_class           = "db.t4g.micro"
  allocated_storage        = 20
  storage_type             = "gp3"
  storage_encrypted        = true

  db_name  = "week10db"
  username = "labadmin"
  password = random_password.database.result

  db_subnet_group_name   = aws_db_subnet_group.database.name
  vpc_security_group_ids = [aws_security_group.database.id]

  publicly_accessible          = false
  multi_az                     = false
  deletion_protection          = false
  skip_final_snapshot          = true
  backup_retention_period      = 0
  delete_automated_backups     = true
  monitoring_interval          = 0
  performance_insights_enabled = false

  tags = {
    Name    = "Week10-RDS-Database"
    Project = "SEIR-Week10"
    Purpose = "Terraform-Training"
  }
}
