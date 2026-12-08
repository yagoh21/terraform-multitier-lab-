variable "project_name" {
  description = "Nome base do projeto"
  type        = string
  default     = "lab-multitier"
}

variable "vpc_cidr" {
  description = "Bloco CIDR da VPC principal"
  type        = string
  default     = "10.10.0.0/16"
}

variable "db_password" {
  description = "Senha do administrador do banco RDS"
  type        = string
  sensitive   = true
}
