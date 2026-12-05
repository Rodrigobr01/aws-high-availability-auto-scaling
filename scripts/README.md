# Validação somente leitura
No Git Bash ou WSL com AWS CLI autenticada:
```bash
bash scripts/validate-infrastructure.sh "Lab Auto Scaling Group"
```
Para Terraform use o nome retornado por terraform output. Defina AWS_REGION se necessário. O script consulta capacidade, integridade, destinos e políticas; não cria ou altera recursos. Teste de sintaxe Bash realizado; chamadas AWS não testadas.
