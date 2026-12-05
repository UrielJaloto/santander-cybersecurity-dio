# Fundamentos de Segurança

Base de conhecimento de segurança do GuardAI. O agente consulta este arquivo ao
responder perguntas de cibersegurança.

## Conceitos fundamentais

- **Vulnerabilidade:** uma fraqueza em um sistema que pode ser explorada (ex.:
  código que concatena entrada do usuário em uma consulta SQL).
- **Ameaça:** um agente ou evento com potencial de explorar a vulnerabilidade.
- **Risco:** a combinação da probabilidade de a ameaça explorar a vulnerabilidade
  com o impacto resultante. Risco = probabilidade × impacto.
- **Exploração (exploit):** o ato ou o código que tira proveito da vulnerabilidade.

## Tríade CIA

- **Confidencialidade:** só quem é autorizado acessa a informação (cifragem,
  controle de acesso).
- **Integridade:** a informação não é alterada indevidamente (hashes, assinatura,
  validação).
- **Disponibilidade:** a informação e os serviços ficam acessíveis quando
  necessários (redundância, backup, resiliência).

## Vulnerabilidades comuns (OWASP)

- **Injection (ex.: SQL Injection):** misturar comando e dados; a entrada do
  usuário é interpretada como parte do comando. Correção: consultas
  parametrizadas / prepared statements.
- **Broken Authentication:** senhas fracas, ausência de MFA, gestão de sessão
  frágil.
- **Broken Access Control:** usuário acessa recurso além da sua permissão.
- **Security Misconfiguration:** padrões inseguros, serviços expostos, mensagens
  de erro verbosas.
- **Sensitive Data Exposure:** dados sensíveis sem cifragem em repouso/trânsito.

## Boas práticas

- Validar e tratar toda entrada; nunca confiar em dados do usuário.
- Consultas parametrizadas no acesso a banco de dados.
- Menor privilégio para contas e processos.
- Senhas fortes e únicas + MFA; nunca armazenar senha em texto claro (usar hash
  com salt).
- Manter sistemas e dependências atualizados.
- Cifrar dados em repouso e em trânsito.
- Registrar e monitorar eventos de segurança.
- Segurança no ciclo de desenvolvimento (DevSecOps): revisão de código e testes
  de segurança antes de produção.
