# Busca a AMI oficial mais recente do Ubuntu 24.04 LTS em us-east-1
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Instância EC2 na sub-rede pública com o Security Group da camada Web
resource "aws_instance" "web_public" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public[0].id
  vpc_security_group_ids      = [aws_security_group.web_sg.id]
  associate_public_ip_address = true

  # Opcional: instala e sobe o Nginx na inicialização para testar HTTP (porta 80)
  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get install -y nginx
              systemctl enable nginx
              systemctl start nginx
              EOF

  tags = {
    Name = "lab-multitier-web-ec2"
  }
}

output "web_public_ip" {
  description = "IP publico da instancia EC2 na camada web"
  value       = aws_instance.web_public.public_ip
}

# Instância EC2 na sub-rede privada com o Security Group da camada de Aplicação
resource "aws_instance" "app_private" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.private[0].id
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  # Sobe um servidor HTTP simples na porta 8080 para simular a camada de aplicação
  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get install -y python3
              nohup python3 -m http.server 8080 --bind 0.0.0.0 >/var/log/app8080.log 2>&1 &
              EOF

  tags = {
    Name = "lab-multitier-app-ec2"
  }
}

output "app_private_ip" {
  description = "IP privado da instancia EC2 na camada de aplicacao"
  value       = aws_instance.app_private.private_ip
}
