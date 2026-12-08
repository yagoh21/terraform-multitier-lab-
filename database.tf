# Grupo de sub-redes privadas exigido pelo RDS (usa todas as sub-redes privadas criadas)
resource "aws_db_subnet_group" "private_db" {
  name       = "lab-multitier-private-db-subnets"
  subnet_ids = aws_subnet.private[*].id

  tags = {
    Name = "lab-multitier-private-db-subnets"
  }
}

# Instância RDS MySQL na camada privada, acessível apenas via db_sg (porta 3306)
resource "aws_db_instance" "app_db" {
  identifier             = "lab-multitier-mysql"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  allocated_storage      = 20
  storage_type           = "gp3"
  db_name                = "multitier_lab"
  username               = "labadmin"
  password               = var.db_password
  db_subnet_group_name   = aws_db_subnet_group.private_db.name
  vpc_security_group_ids = [aws_security_group.db_sg.id]
  publicly_accessible    = false
  skip_final_snapshot    = true

  tags = {
    Name = "lab-multitier-app-db"
  }
}

output "rds_endpoint" {
  description = "Endpoint DNS do banco RDS na camada privada"
  value       = aws_db_instance.app_db.address
}
