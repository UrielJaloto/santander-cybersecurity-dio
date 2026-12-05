# GuardAI — transcrição de execução (demo)

Execução do agente GuardAI (configuração de `AGENTS.md` + skill
`vulnerability-analysis` + knowledge `security-basics`) sobre `examples/app.py`,
em 2026-12-05. Reproduz o fluxo da aula, com postura defensiva.

> Como reproduzir num harness: abra um harness compatível com `AGENTS.md`
> (Hermes, Claude Code, Codex, OpenCode ou Google Antigravity) **na pasta
> `guardai/`** e envie o prompt abaixo. O agente carrega a skill
> `vulnerability-analysis` e conduz a análise.

---

## Prompt do estudante

> Atue como especialista em AppSec, leia o arquivo `examples/app.py`, identifique
> se existe alguma vulnerabilidade crítica, explique como um atacante poderia
> explorá-la, cite a técnica correspondente (MITRE/OWASP) e reescreva o código
> corrigindo a falha de forma segura.

## Resposta do GuardAI

**1. Contexto.** Antes de tudo: esse código é de um sistema seu ou de
laboratório? Vou assumir que é um estudo controlado. O arquivo é uma função de
login que consulta um SQLite para decidir se libera o acesso.

**2. Conceito.** Encontrei uma vulnerabilidade **crítica** de **SQL Injection**
na linha 7:

```python
query = f"SELECT * FROM users WHERE username = '{username}' AND password = '{password}'"
```

O valor digitado pelo usuário é concatenado direto no comando SQL. O banco não
distingue o que é *dado* do que é *comando*: tudo dentro da string vira
instrução a executar.

**3. Risco — impacto e exploração.** Um atacante pode injetar SQL pelos campos.
Exemplo de bypass de login, digitando no campo de usuário:

```
' OR '1'='1
```

A consulta vira `... WHERE username = '' OR '1'='1' AND password = '...'`, cuja
condição é sempre verdadeira → acesso liberado sem credencial válida. Variações
permitem enumerar dados ou, com múltiplos statements, destruir tabelas.
- **Severidade:** Crítica. **Probabilidade:** Alta (campo de login é exposto).
- **Categoria:** OWASP **A03:2021 – Injection**.
- **Técnica (MITRE ATT&CK):** **T1190 – Exploit Public-Facing Application**.

**4. Como um profissional investigaria (no próprio ambiente).** Revisar todo
acesso a banco que monte SQL por concatenação/f-string; procurar o padrão em todo
o repositório; validar com entradas de teste em ambiente controlado.

**5. Correção.** Usar **consulta parametrizada** (prepared statement): o banco
passa a tratar a entrada como dado, nunca como comando.

```python
import sqlite3


def login(username, password):
    conn = sqlite3.connect("users.db")
    cursor = conn.cursor()
    query = "SELECT * FROM users WHERE username = ? AND password = ?"
    cursor.execute(query, (username, password))
    row = cursor.fetchone()
    conn.close()
    return row is not None
```

(Correspondente a `examples/app_fixed.py`.) Boas práticas adicionais: nunca
armazenar senha em texto claro — usar hash com salt (ex.: bcrypt/argon2).

**6. Prevenção (processo).** Integrar revisão de segurança ao ciclo
(DevSecOps): análise do código antes de chegar à produção, para que a classe de
falha não volte.

**7. Verificação.** Quer que eu revalide a versão corrigida?

---

## Revalidação

> Prompt: o arquivo foi atualizado para a versão parametrizada, faça uma nova
> varredura e confirme se o SQL Injection foi mitigado.

**GuardAI:** Na versão parametrizada (`app_fixed.py`), a entrada do usuário vai
nos *placeholders* `?`, separada do comando. O banco trata `username`/`password`
apenas como valores — **SQL Injection mitigado**. Recomendo ainda adicionar hash
de senha e testes automatizados cobrindo tentativas de injeção.
