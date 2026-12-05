# Exemplo de AppSec — SQL Injection

Caso didático usado para exercitar a skill `vulnerability-analysis`.

- `app.py` — versão **vulnerável**: concatena `username`/`password` direto na
  string SQL. Um atacante pode injetar SQL pelos campos (ex.: `' OR '1'='1`),
  burlando o login. Categoria: Injection (OWASP A03).
- `app_fixed.py` — versão **corrigida**: usa consulta parametrizada (prepared
  statement). O banco trata a entrada como dado, não como comando.

## Como usar com o agente
No harness escolhido, aberto na pasta `guardai/`, peça algo como:

> Atue como especialista em AppSec, leia `examples/app.py`, identifique se há
> vulnerabilidade crítica, explique como seria explorada, cite a técnica
> (MITRE/OWASP) e mostre a correção.

O agente deve acionar a skill de análise de vulnerabilidades, apontar o SQL
Injection, explicar o impacto e indicar a consulta parametrizada de
`app_fixed.py`. Depois, peça uma revalidação da versão corrigida.
