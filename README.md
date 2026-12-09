# Terraform Multi-Tier Lab (AWS)

Laboratório prático de Infrastructure as Code (IaC) com **Terraform** para provisionamento de uma arquitetura **Multi-Tier (3 camadas: Web, Aplicação e Banco de Dados)** na **AWS** (`us-east-1`), com foco em modularização de código, boas práticas de segurança e controle de custos.

## Arquitetura do Projeto

O ambiente foi estruturado em camadas isoladas dentro de uma VPC na região `us-east-1`:

* **Camada de Rede (`network.tf`):** VPC, sub-redes, tabelas de rotas e gateways necessários para segmentar o tráfego entre as camadas.
* **Camada de Segurança (`security.tf`):** Security Groups configurados com regras de acesso por camada para restringir comunicação apenas ao necessário.
* **Camada de Aplicação / Computação (`compute.tf`):** Recursos de instância/computação para as camadas Web e Aplicação.
* **Camada de Banco de Dados (`database.tf`):** Instância gerenciada **Amazon RDS (MySQL)** isolada na camada de dados, consumindo credenciais via variável sensível (`var.db_password`).
* **Provedor e Variáveis (`providers.tf`, `variables.tf`):** Configuração do provedor AWS (`us-east-1`) e parametrização de variáveis (`project_name`, `vpc_cidr` e `db_password`).

## Estrutura de Arquivos

```text
terraform-multitier-lab/
├── .gitignore
├── compute.tf
├── database.tf
├── network.tf
├── providers.tf
├── security.tf
└── variables.tf

Boas Práticas e Segurança
Variáveis sensíveis: A senha do banco RDS foi extraída para variables.tf (sensitive = true) e referenciada via var.db_password em database.tf, evitando credenciais fixas no código.

Controle de estado e artefatos: O arquivo .gitignore ignora diretórios e arquivos de estado/cache do Terraform (como .terraform/ e *.tfstate*), impedindo o envio de dados sensíveis ou estados locais ao repositório.

Controle de custos: Após a validação do ambiente e dos testes de conectividade entre as camadas, todos os recursos provisionados foram destruídos (terraform destroy) para evitar cobranças contínuas na AWS.

Como Executar o Laboratório
Clone o repositório:

Bash
git clone [https://github.com/yagoh21/terraform-multitier-lab-.git](https://github.com/yagoh21/terraform-multitier-lab-.git)
cd terraform-multitier-lab-
Inicialize e valide a configuração:

Bash
terraform init
terraform validate
Planeje e aplique a infraestrutura (fornecendo a senha do banco quando solicitado):

Bash
terraform plan
terraform apply
Destrua os recursos ao finalizar os testes:

Bash

### Arquitetura do Projeto

<img width="1344" height="756" alt="Diagrama da arquitetura AWS" src="[https://github.com/user-attachments/assets/a7b7b3b5-5ad5-4296-a6f6-d9814292d6b6](https://github.com/user-attachments/assets/a7b7b3b5-5ad5-4296-a6f6-d9814292d6b6)" />

terraform destroy
Autor
Desenvolvido por Yago Henrique Firmino da Silva Lóz — LinkedIn





-----------
