# Skill: Análise de logs de segurança

Documentação para humanos. Skill extra do GuardAI (contribuição própria, além da
`vulnerability-analysis`), atendendo ao desafio final da aula de criar novas
habilidades.

- **Objetivo:** ajudar o estudante a investigar logs e identificar atividade
  suspeita como um analista de blue team / resposta a incidentes.
- **Fluxo:** origem → linha de base → indicadores → correlação → risco e resposta
  → prevenção → verificação.
- **Comportamento do agente:** definido em `SKILL.md`.
- **Postura:** defensiva; só logs do próprio ambiente/laboratório; não ensina
  evasão de detecção.
