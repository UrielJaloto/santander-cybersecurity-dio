# Relatório de Pentest — Laboratório de Força Bruta com Medusa

> Relatório de laboratório educacional (DIO — Cibersegurança do Zero à Prática).
> Ambiente isolado, próprio, rede host-only sem internet.
> **Os resultados marcados com ⏳ são os achados esperados e devem ser validados
> na execução real das VMs** (ver `WALKTHROUGH.md`); substitua os `____` pelos
> dados reais e anexe evidências em `report/evidence/`.

## 1. Escopo
- **Tipo:** estudo autorizado em laboratório (força bruta / password spraying).
- **Atacante:** Kali Linux 2026.3 (IP: `____`).
- **Alvo:** Metasploitable 2 (IP: `____`).
- **Rede:** VirtualBox host-only, sem acesso à internet.
- **Data:** `____`.
- **Autorização:** laboratório de propriedade do próprio estudante.

## 2. Metodologia
Reconhecimento (nmap) → geração de wordlists → força bruta por serviço (Medusa,
Hydra) → cadeia SMB (enum4linux + spraying) → validação (smbclient) →
recomendações de mitigação.

## 3. Reconhecimento
Serviços esperados no Metasploitable 2 (⏳ validar com `discover.sh`):

| Porta | Serviço | Versão esperada |
|-------|---------|-----------------|
| 21 | FTP | vsftpd 2.3.4 |
| 22 | SSH | OpenSSH 4.7p1 |
| 23 | Telnet | Linux telnetd |
| 80 | HTTP | Apache 2.2.8 (DVWA) |
| 139/445 | SMB | Samba 3.0.20 |
| 3306 | MySQL | 5.0.51a |
| 5432 | PostgreSQL | 8.3.x |
| 8180 | HTTP | Apache Tomcat 5.5 |

## 4. Achados por serviço

### 4.1 SSH (Medusa)
- Comando: `medusa -h <target> -U wordlists/users.txt -P wordlists/passwords.txt -M ssh`
- ⏳ Credenciais esperadas: `msfadmin:msfadmin`, possivelmente `user:user`,
  `postgres:postgres`.
- Severidade: **Crítica** — acesso administrativo remoto com senha trivial.
- Evidência: `report/evidence/____`

### 4.2 FTP / Telnet
- Comando: `medusa -h <target> ... -M ftp` / `-M telnet`
- ⏳ Esperado: `msfadmin:msfadmin` em ambos; serviços em texto claro.
- Severidade: **Alta** — credenciais e dados trafegam sem criptografia.

### 4.3 Formulário de login web (DVWA)
- Comando: `hydra ... http-post-form "/dvwa/login.php:username=^USER^&password=^PASS^&Login=Login:Login failed"`
- ⏳ Esperado: `admin:password`.
- Severidade: **Alta** — sem rate limiting nem bloqueio de conta.

### 4.4 Cadeia SMB (enumeração + spraying)
- Enumeração: `enum4linux -a <target>` → ⏳ lista shares (`tmp`, `opt`) e usuários.
- Spraying: `medusa -h <target> -U users.txt -p <senha> -M smbnt`.
- ⏳ Contas válidas: `msfadmin`.
- Validação: `smbclient -L //<target> -U msfadmin` → ⏳ acesso concedido.
- Severidade: **Alta**.

## 5. Resumo de risco
| Achado | Serviço | Severidade | Probabilidade |
|--------|---------|------------|---------------|
| Senha padrão administrativa | SSH | Crítica | Alta |
| Credenciais em texto claro | FTP/Telnet | Alta | Alta |
| Login web sem proteção anti-brute-force | HTTP/DVWA | Alta | Alta |
| Contas SMB fracas | SMB | Alta | Média |

## 6. Recomendações de mitigação
- Trocar todas as senhas padrão; exigir senhas fortes e únicas; bloquear senhas
  comuns/vazadas.
- Rate limiting e bloqueio de conta após N tentativas; implantar **fail2ban**.
- **MFA** nos serviços expostos (SSH, web).
- Abolir protocolos em texto claro: substituir Telnet/FTP por SSH/SFTP.
- Desativar serviços não usados; restringir exposição (VPN / segmentação de rede).
- Monitorar e alertar sobre falhas de autenticação repetidas.

## 7. Limitações observadas do Medusa
- Pouco eficaz contra formulários web dinâmicos (usar Patator / Burp Suite).
- Não quebra hashes offline (usar John the Ripper).
- ⏳ Observações adicionais da execução: `____`

## 8. Conclusão
⏳ Preencher após a execução: o Metasploitable 2 demonstra, de forma controlada,
como senhas fracas/padrão e serviços sem proteção anti-brute-force levam a
comprometimento rápido. As mitigações da seção 6 eliminam a maior parte da
superfície de ataque explorada.
