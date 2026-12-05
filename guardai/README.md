# GuardAI — agente de IA para AppSec

Projeto de estudo (DIO — Cibersegurança do Zero à Prática). Especializa o agente
open-source **DIO Agent** para atuar como mentor de **cibersegurança defensiva**
(AppSec / blue team): análise de vulnerabilidades com foco em entender, detectar
e corrigir. Finalidade educacional. Veja `PLAN.md`.

Base: https://github.com/digitalinnovationone/dio-agent (os arquivos do agente
foram incorporados aqui e especializados).

## O que foi adicionado à base
- **Skill `vulnerability-analysis`** (`skills/vulnerability-analysis/`) — roteiro
  de análise defensiva: contexto → risco → impacto → correção → prevenção, com
  regras explícitas de não produzir ataques contra sistemas reais.
- **Skill `log-analysis`** (`skills/log-analysis/`) — contribuição extra:
  investigação defensiva de logs (base → indicadores → correlação → resposta),
  atendendo ao desafio final da aula de criar novas habilidades.
- **Knowledge `security-basics`** (`agent/knowledge/security-basics.md`) —
  vulnerabilidade, ameaça, risco, tríade CIA, OWASP, boas práticas.
- **Persona e `AGENTS.md`** — registram a especialização em segurança e quando
  acionar a nova skill.
- **Exemplo de AppSec** (`examples/`) — código com SQL Injection e a versão
  corrigida com consulta parametrizada.

## Como rodar
1. Instale um harness compatível com `AGENTS.md` (ex.: Claude Code, Hermes,
   Codex, OpenCode, Google Antigravity).
2. Abra o harness **na pasta `guardai/`** (importante: ele precisa enxergar os
   arquivos daqui).
3. Peça uma auditoria de `examples/app.py` (ver `examples/README.md`) e observe o
   agente acionar a skill de análise de vulnerabilidades.

## Execução de exemplo
`report/demo-run.md` traz uma execução do agente auditando `examples/app.py`
(identifica o SQL Injection, cita OWASP A03 / MITRE T1190, corrige com consulta
parametrizada e revalida), com o prompt para reproduzir num harness.

## Estrutura
```
guardai/
  AGENTS.md, CLAUDE.md          definição do agente (fonte de verdade)
  agent/persona.md, agent/knowledge/
  skills/<varias>/SKILL.md      inclui vulnerability-analysis
  examples/                     caso vulnerável + corrigido
```

## Referência
Transcrições das aulas: `../docs/transcricoes/03 - GuardAI.md`
