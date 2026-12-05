# Desafio 1 — Brute Force com Medusa (Kali + Metasploitable 2)

Laboratório 100% controlado e offline, para estudo de cibersegurança. Todos os
alvos são máquinas virtuais propositalmente vulneráveis numa rede isolada. Nada
aqui é direcionado a sistemas de terceiros.

## Objetivo
Montar um ambiente de laboratório (atacante Kali + alvo Metasploitable 2 em rede
host-only) e documentar uma campanha de ataques de força bruta / password
spraying contra múltiplos serviços, encerrando com mitigações e um relatório.

## Entrega final
Repositório GitHub com: README, scripts de apoio, wordlists de exemplo (geradas,
não vazamentos reais), um relatório de pentest em `report/` e evidências
(prints/saídas) de cada etapa.

## Ambiente (a preparar depois, não agora)
- VirtualBox com rede **host-only** (sem acesso à internet para o alvo).
- VM atacante: **Kali Linux**.
- VM alvo: **Metasploitable 2** (e, para a parte de SMB, um alvo mal configurado).
- Ferramentas: Medusa, Hydra, Ncrack, John, WPScan, Patator, nmap, smbclient,
  enum4linux.

## Roteiro (baseado nas aulas)
1. **Fundamentos** — tipos de ataque de senha; brute force vs. password spraying
   vs. credential stuffing; cuidados éticos e legais (só em ambiente próprio).
2. **Ferramentas de brute force** — comparar Hydra, Ncrack, John, WPScan,
   Patator e Medusa: para que serve cada uma, sintaxe básica, um exemplo por
   ferramenta contra o alvo.
3. **Subir o laboratório** — instalar/importar as VMs, configurar a rede
   host-only, confirmar conectividade Kali ↔ Metasploitable, descobrir o alvo
   com nmap.
4. **Wordlists** — criar listas de usuários e de senhas comuns; gerar wordlists
   customizadas (ex.: crunch / cewl) a partir de um contexto fictício.
5. **Ataques por serviço**:
   - SSH / FTP / Telnet no Metasploitable com Medusa e Hydra.
   - Formulário de **login web** (brute force em HTTP POST).
   - **Cadeia SMB**: enumeração (nmap/enum4linux), montar lista de usuários,
     password spraying, validar acesso com smbclient.
6. **Cenário corporativo mal configurado** — simular senhas fracas/reutilizadas
   e mostrar o spraying tendo sucesso.
7. **Mitigações** — limites de tentativa, lockout, MFA, senhas fortes, fail2ban,
   monitoração; limitações do Medusa.
8. **Relatório** — escopo, metodologia, achados por serviço, evidências,
   recomendações.

## Estrutura planejada do repo
```
medusa-brute-force/
  README.md
  lab/            # notas de setup das VMs e da rede
  wordlists/      # listas de exemplo geradas no lab
  scripts/        # helpers (nmap, loops de ataque, geração de wordlist)
  report/         # relatório de pentest + evidências
```

## Transcrições de referência
`../docs/transcricoes/01 - Medusa Brute Force.md`

## Perguntas em aberto (resolver antes de executar)
- Já tem as ISOs/appliances do Kali e do Metasploitable 2, ou baixo/preparo?
- Quanto de RAM/CPU disponível para rodar 2 VMs simultâneas?
- Quer o relatório em PT ou EN? (o resto do repo fica em EN)
