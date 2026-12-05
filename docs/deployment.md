# Implantação manual — registro técnico original

1. No ambiente autorizado do laboratório, criar AMI a partir do servidor web existente e aguardar disponibilidade.
2. Criar Target Group de instâncias HTTP:80, IPv4, HTTP1 na Lab VPC. Não registrar instâncias manualmente.
3. Criar ALB LabELB voltado à internet, IPv4, em Public Subnet 1 (10.0.0.0/24) e Public Subnet 2 (10.0.2.0/24), usando Web Security Group e listener HTTP:80 com encaminhamento ao lab-target-group.
4. Criar lab-app-launch-template com Web Server AMI, t3.micro, grupo de segurança web, sem par de chaves ou sub-rede fixa.
5. Criar Lab Auto Scaling Group com Private Subnet 1 (10.0.1.0/24) e Private Subnet 2 (10.0.3.0/24), anexar o Target Group, habilitar EC2 e ELB health checks e tolerância de 300 segundos.
6. Configurar capacidade 2/2/4 (mínima/desejada/máxima), Target Tracking CPU 50%, aquecimento de 300 segundos, tag Name=Lab Instance propagada.
7. Verificar destinos Healthy e abrir DNS do ALB. Executar teste de carga somente na aplicação autorizada do laboratório. Observar CloudWatch e expansão.
8. Após validação, encerrar exclusivamente o servidor original se exigido pelo laboratório, confirmar aplicação disponível, submeter avaliação e finalizar ambiente. Essas verificações finais não foram comprovadas na conversa.

## Configuração de health checks
HTTP GET /, porta de tráfego, código 200, intervalo 30 s, timeout 5 s, limiar saudável 5 e não saudável 2.
