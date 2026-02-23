# AWS Bastion Host + EC2 Privada com Terraform

Este projeto demonstra uma arquitetura segura na AWS utilizando Terraform, onde uma instância EC2 privada só pode ser acessada através de um Bastion Host.

Projeto ideal para estudo de Cloud, Terraform e redes na AWS.

🖼️ Diagrama da arquitetura

Seu computador → Bastion Host → EC2 privada

---

## 🧱 Arquitetura

Infraestrutura criada:

- VPC customizada
- Subnet pública
- Subnet privada
- Internet Gateway
- Bastion Host (EC2 pública)
- EC2 privada (sem IP público)
- Security Groups restritivos
- Acesso SSH somente via Bastion
- Sem NAT Gateway (instância privada sem internet)

Fluxo de acesso:

Seu computador → Bastion Host → EC2 privada

---

## 🎯 Objetivo do projeto

Demonstrar na prática:

- Diferença entre subnet pública e privada
- Uso de Bastion Host para acesso seguro
- Security Groups referenciando outros SG
- SSH Agent Forwarding
- Infraestrutura modular com Terraform
- Boas práticas de segurança em cloud

---

## 📋 Pré-requisitos

Antes de iniciar:

- Terraform instalado (>= 1.5)
- AWS CLI configurado (SSO ou access key)
- Conta AWS ativa
- Key Pair criada na AWS
- Seu IP público

Descobrir IP:

bash
curl -4 ifconfig.me

⚙️ Configuração

Criar arquivo terraform.tfvars na raiz:

my_ip_cidr = "SEU_IP_PUBLICO/32"
key_name   = "nome-da-key-na-aws"

Exemplo:

my_ip_cidr = "177.142.177.114/32"
key_name   = "lab-bastion"

⚠️ O key_name deve ser o nome da chave na AWS, não o arquivo .pem.

🚀 Subir infraestrutura

terraform init
terraform plan
terraform apply

Após o apply, serão exibidos:

IP público do Bastion
IP privado da EC2 interna

🔐 Acesso ao Bastion Host

Carregar chave no agente SSH:

chmod 600 ~/.ssh/sua-chave.pem
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/sua-chave.pem

Conectar:

ssh -A ec2-user@$(terraform output -raw bastion_public_ip)
🔑 Acesso à instância privada

Dentro do bastion:

ssh ec2-user@$(terraform output -raw private_instance_ip)

Se entrar → arquitetura funcionando corretamente.

🧪 Testes de validação

Dentro da EC2 privada:

Verificar IP:

ip a

Deve aparecer IP 10.10.2.x

Testar internet (deve falhar):

curl -4 ifconfig.me

Isso confirma que a instância é privada e sem saída direta.

🔎 O que este projeto demonstra tecnicamente

VPC e subnets customizadas

Bastion Host como ponto de acesso seguro

Security Groups com referência entre si

Isolamento de rede

SSH agent forwarding

Terraform modular

Boas práticas de segurança em cloud

💸 Destruir infraestrutura (evitar custos)

Quando terminar:

terraform destroy
👨‍💻 Autor

Projeto de estudo em Cloud e Terraform focado em transição para carreira em Cloud/DevOps.
