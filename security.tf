# 1. Security Group - Camada Web / Pública
resource "aws_security_group" "web_sg" {
  name        = "lab-multitier-web-sg"
  description = "Permite trafego HTTP/HTTPS na camada publica"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "HTTP da internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS da internet"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "lab-multitier-web-sg"
  }
}

# 2. Security Group - Camada de Aplicacao (Privada)
resource "aws_security_group" "app_sg" {
  name        = "lab-multitier-app-sg"
  description = "Permite trafego apenas vindo da camada Web"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "Porta da aplicacao vinda do Web SG"
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    security_groups = [aws_security_group.web_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "lab-multitier-app-sg"
  }
}

# 3. Security Group - Camada de Banco de Dados (Privada)
resource "aws_security_group" "db_sg" {
  name        = "lab-multitier-db-sg"
  description = "Permite conexoes MySQL/MariaDB apenas da camada de Aplicacao"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "MySQL/MariaDB vindo do App SG"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "lab-multitier-db-sg"
  }
}
