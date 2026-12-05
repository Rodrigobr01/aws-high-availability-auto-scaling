# AWS High Availability & Auto Scaling
[![AWS Infrastructure CI](https://github.com/Rodrigobr01/aws-high-availability-auto-scaling/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/Rodrigobr01/aws-high-availability-auto-scaling/actions/workflows/ci.yml)

![AWS](https://img.shields.io/badge/Cloud-AWS-FF9900)
![Terraform](https://img.shields.io/badge/Terraform-Validated-844FBA)
![Bash](https://img.shields.io/badge/Bash-ShellCheck_Passed-4EAA25)
![IaC](https://img.shields.io/badge/Infrastructure_as_Code-Terraform-blue)
![Status](https://img.shields.io/badge/Status-Portfolio_Project-success)


Projeto de portfólio de Rodrigo Pereira Brizola — AWS re/Start, Escola da Nuvem.

## Objetivo
Demonstrar elasticidade horizontal, distribuição de tráfego HTTP e monitoramento de uma aplicação em duas zonas de disponibilidade na região us-west-2 (Oregon).

![Arquitetura](architecture/aws-architecture.png)

## Resultados observados em 05/12/2026
| Indicador | Resultado |
|---|---|
| Instâncias iniciais / máximo atingido | 2 / 4 |
| Crescimento da capacidade | 100% |
| CPU exibida pela aplicação | 88% (não equivale à média do grupo) |
| Meta de CPU média | 50% |
| Destinos saudáveis no pico | 4/4 |
| Zonas | us-west-2a e us-west-2b |

O laboratório foi realizado via console AWS. A validação final após exclusão do servidor original e a nota oficial não foram confirmadas. Os dados acima foram transcritos das saídas do console fornecidas durante o exercício, não são métricas coletadas por este repositório.

## Arquitetura
ALB público HTTP:80, grupo de destino HTTP:80, EC2 t3.micro em duas sub-redes privadas e ASG com mínimo 2, desejado inicial 2 e máximo 4. AMI personalizada e Launch Template padronizam os servidores. CloudWatch fornece alarmes para a política Target Tracking.

## Navegação
- [Implantação e configuração](docs/deployment.md)
- [Troubleshooting](docs/troubleshooting.md)
- [Resultados e evidências](docs/test-results.md)
- [Publicação pelo VS Code](docs/github.md)
- [Terraform — implementação complementar](terraform/README.md)
- [Script de validação somente leitura](scripts/validate-infrastructure.sh)

## Status e limitações
- Console AWS: escala de 2 para 4 e quatro destinos saudáveis observados.
- Terraform: código complementar, não implantado nem validado contra uma conta AWS.
- Bash: utilitário complementar, não executado contra AWS.
- HTTP sem TLS é adequado somente à demonstração; produção requer HTTPS, controles de acesso, observabilidade, análise de custos e testes de falha.
- Não inclui credenciais, IDs reais, endpoint ativo ou material protegido do curso.

## Referências
- https://docs.aws.amazon.com/autoscaling/ec2/userguide/what-is-amazon-ec2-auto-scaling.html
- https://docs.aws.amazon.com/elasticloadbalancing/latest/application/introduction.html
- https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/WhatIsCloudWatch.html
