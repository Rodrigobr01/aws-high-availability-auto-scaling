# Troubleshooting

## Política de scaling falhou
Sintoma: função vinculada ao serviço ainda indisponível. O grupo já existia, portanto não foi recriado. Após aguardar, a função AWSServiceRoleForAutoScaling apareceu associada; foi criada a política dinâmica de CPU 50% e os dois alarmes foram confirmados. A propagação IAM é a hipótese indicada pela mensagem, não uma causa auditada.

## Target Group mostrou zero destinos
Foi verificada a guia Integrações do ASG, que mostrava o grupo correto. Ao consultar novamente o Target Group, quatro destinos Healthy estavam presentes. Não houve registro manual relatado. Causa exata não determinada; possível atraso de atualização.

## Diagnóstico futuro
- HTTP 503: consultar destinos registrados, listener e health checks.
- Unhealthy: verificar porta, resposta HTTP, security groups e logs da aplicação.
- Falha de lançamento: consultar Activity History, disponibilidade do tipo, AMI e permissões.
- Alarmes sem dados: conferir métrica, região, frequência e aguardar avaliação.
