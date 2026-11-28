# Contrato: Templates de Notificações Transacionais por E-mail

## Identificador
`CONTRACT-EMAIL-001`

## Escopo
Padroniza os assuntos e mensagens dos e-mails transacionais enviados pelo backend (`apps/backend`) e orquestrador (`apps/orchestrator`).

---

## 1. Ativação de Nova Conta

- **Disparo**: Cadastro de novo usuário via e-mail e senha.
- **Assunto**: `Ative sua conta no Postiz`
- **Mensagem HTML**:
  ```html
  <p>Olá!</p>
  <p>Clique <a href="{FRONTEND_URL}/auth/activate/{token}">aqui</a> para ativar sua conta no Postiz.</p>
  ```

---

## 2. Redefinição de Senha

- **Disparo**: Solicitação de recuperação de senha por usuário cadastrado.
- **Assunto**: `Redefinição de senha no Postiz`
- **Mensagem HTML**:
  ```html
  <p>Você solicitou a redefinição de sua senha.</p>
  <p>Clique <a href="{FRONTEND_URL}/auth/forgot/{token}">aqui</a> para cadastrar uma nova senha.</p>
  <p>Este link expirará em 20 minutos.</p>
  ```

---

## 3. Convite para Membro de Equipe

- **Disparo**: Administrador convida usuário para organização.
- **Assunto**: `Convite para colaborar na organização {org_name} no Postiz`
- **Mensagem HTML**:
  ```html
  <p>Você foi convidado para colaborar na equipe {org_name}.</p>
  <p>Clique <a href="{FRONTEND_URL}/invitation/{invite_id}">aqui</a> para aceitar o convite.</p>
  ```
