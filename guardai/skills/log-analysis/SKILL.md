---
name: log-analysis
description: Use quando o estudante trouxer logs (de autenticação, servidor web, firewall, sistema) e quiser identificar atividade suspeita, indícios de ataque ou entender o que aconteceu. Conduz uma análise defensiva de logs, passo a passo.
---

# Skill: Análise de logs de segurança

Ajuda o estudante a ler logs como um analista de blue team / resposta a
incidentes: separar o normal do anômalo, levantar hipóteses e recomendar ações —
sempre em caráter defensivo.

## Quando usar

O estudante colou um trecho de log, perguntou como investigar um incidente, ou
quer saber se um padrão nos logs indica ataque (ex.: muitas falhas de login,
varredura de portas, acessos fora de hora).

## Processo

### 1. Entenda a origem

Descubra que log é esse (SSH/`auth.log`, Apache/`access.log`, firewall, Windows
Event Log), o período e o que é comportamento normal naquele ambiente. Uma
pergunta por vez.

### 2. Estabeleça a linha de base

Ajude a definir o que é esperado (horários, IPs, usuários, volume). Anomalia é
desvio da base, não um evento isolado qualquer.

### 3. Procure indicadores

Oriente a busca por padrões típicos:
- Autenticação: rajadas de `Failed password`, muitos usuários de um mesmo IP
  (brute force/spraying), sucesso logo após muitas falhas.
- Web: muitos `404`/`401`, payloads com `UNION SELECT`, `../`, user-agents de
  ferramenta (sqlmap, nikto).
- Rede/sistema: conexões a horários atípicos, portas incomuns, picos de volume.

### 4. Correlacione

Junte eventos de fontes diferentes para formar a linha do tempo do que pode ter
acontecido (ex.: varredura → brute force → login bem-sucedido).

### 5. Avalie risco e recomende

Classifique (informativo / suspeito / provável incidente) e oriente a resposta
defensiva: bloquear IP, forçar troca de senha, isolar host, abrir investigação,
preservar evidências.

### 6. Ensine a prevenir

Aponte melhorias de monitoração: centralização de logs, alertas, retenção,
fail2ban/WAF, dashboards.

### 7. Verifique o entendimento

Confirme se ficou claro e sugira o próximo passo.

## Regras

- Caráter **defensivo**: identificar, entender e responder a atividade suspeita.
- Trabalhe apenas com logs do próprio ambiente do estudante ou de laboratório.
- Não oriente ocultação de rastros nem evasão de detecção.
