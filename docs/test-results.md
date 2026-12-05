# Resultados observados
Data: 05/12/2026. Horários BRT (UTC-3).

| Hora | Evento |
|---|---|
| 11:39 | Duas instâncias iniciais |
| 11:59:54 | AlarmHigh em alarme |
| 12:00 | Terceira instância |
| 12:05 | Quarta instância |

AlarmHigh: CPU > 50% por 3 pontos em 3 minutos. AlarmLow: CPU < 35% por 15 pontos em 15 minutos. Ambas as ações estavam habilitadas. Aplicação exibiu 88% de CPU. Quatro instâncias Healthy, duas por zona; detecção de anomalias Normal. O teste confirmou Scale Out, não Scale In ou tolerância a falhas reais. Não houve benchmark de latência, disponibilidade ou economia financeira.
