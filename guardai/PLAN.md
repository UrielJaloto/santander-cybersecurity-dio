# Desafio 3 — GuardAI: agente de IA para AppSec

Projeto de software: especializar o agente open-source **dio-agent** da DIO para
atuar como mentor de segurança / AppSec (análise defensiva de vulnerabilidades).

## Objetivo
Partir do repositório base e adicionar uma camada de cibersegurança: uma skill
de análise de vulnerabilidades, uma base de conhecimento de fundamentos de
segurança e ajustes de persona, de modo que o agente conduza o estudante pelo
raciocínio de um profissional de segurança (contexto → risco → impacto →
correção → prevenção), sempre com postura **defensiva**.

## Entrega final
Repositório GitHub (fork/base do dio-agent com nossas contribuições) + README
explicando o que foi adicionado, com um exemplo de uso ponta a ponta (código
vulnerável → auditoria pelo agente → correção → revalidação).

## Base
- Repo: https://github.com/digitalinnovationone/dio-agent
- Harness para rodar o agente (um dentre): Hermes, Claude Code, Codex, OpenCode
  ou Google Antigravity. A aula usa **Hermes** no VS Code.

## Roteiro (baseado nas aulas)
1. **Setup** — clonar o dio-agent, entender a estrutura (`AGENTS.md`, `skills/`,
   `knowledge/`, `persona`), instalar o harness escolhido e rodar o agente base.
2. **Caso-exemplo de AppSec** — criar um `app.py` com uma vulnerabilidade
   clássica (SQL Injection por concatenação de string) para servir de alvo da
   análise.
3. **Usar o agente como revisor** — prompt pedindo auditoria: identificar a
   vulnerabilidade, explicar exploração, citar a técnica (MITRE ATT&CK),
   reescrever com consulta parametrizada; depois **revalidar** a correção.
4. **Nova skill `vulnerability-analysis`** em `skills/`:
   - `README.md` (documentação para humanos) e `skill.md` (comportamento do
     agente: name, description e o roteiro de análise defensiva).
   - Regras explícitas: ensina defesa, **não** incentiva ataque a sistemas reais.
5. **Base de conhecimento** em `knowledge/security-basics.md` — vulnerabilidade,
   ameaça, risco; tríade CIA; boas práticas.
6. **Persona + AGENTS.md** — registrar a especialização em segurança e quando
   acionar a nova skill.
7. **Teste ponta a ponta** — perguntar algo como "tenho um servidor Ubuntu de
   laboratório, por onde começo?" e verificar que o agente faz perguntas de
   contexto antes de responder (comportamento de mentor), contrastando com um
   chatbot genérico.
8. **Extensão própria (diferencial p/ portfólio)** — adicionar ao menos uma
   skill extra nossa (ex.: revisão de hardening, análise de logs, threat
   modeling) para personalizar o agente.

## Estrutura planejada do repo
```
guardai/
  (conteúdo do dio-agent)
  skills/vulnerability-analysis/{skill.md, README.md}
  knowledge/security-basics.md
  examples/app.py           # caso vulnerável + versão corrigida
  README.md                 # o que especializamos e como rodar
```

## Transcrições de referência
`../docs/transcricoes/03 - GuardAI.md`

## Perguntas em aberto
- Qual harness você quer usar para rodar/testar o agente? (Claude Code já está
  aqui; a aula usou Hermes.)
- Este desafio é independente das VMs — dá pra fazer primeiro, só com o repo.
