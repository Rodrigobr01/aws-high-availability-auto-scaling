# Terraform — extensão de estudo
Não foi implantado nem validado com Terraform nesta sessão. Reutiliza uma VPC, duas sub-redes públicas (com rota IGW), duas privadas em AZs distintas e uma AMI própria com servidor HTTP inicializado automaticamente e GET / retornando 200. Não cria VPC, AMI, NAT ou aplicação. A AMI deve ser compatível com IMDSv2. Acesso público restrito ao CIDR escolhido; SGs distintos para ALB e EC2. Esta é uma melhoria em relação à configuração manual, não uma reprodução exata.

## Antes de executar
Use conta de testes autorizada, permissões adequadas e orçamento. ALB, EC2, EBS, IP público e outros recursos podem gerar custos. Não execute no Vocareum sem autorização. Nunca compartilhe credenciais. Não reutilize nomes existentes nem importe recursos do laboratório neste estado.
Instale Terraform e AWS CLI, autentique com perfil autorizado e confirme conta/região. Copie terraform.tfvars.example para terraform.tfvars e substitua todos os exemplos. Verifique CIDR real, VPC e AZs.
```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=preview.tfplan
```
Revise o plano. Somente após confirmar custos e permissões, execute terraform apply preview.tfplan.
Use a URL de saída para testar HTTP e o script de validação com o nome do grupo de saída.
No fim, revise terraform plan -destroy antes de executar terraform destroy e confirme a remoção dos recursos. A VPC e AMI preexistentes não são gerenciadas por este código.
