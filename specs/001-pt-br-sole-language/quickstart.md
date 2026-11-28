# Guia de Validação Rápida (Quickstart): Suporte a Português do Brasil como Idioma Único

## Objetivo
Este guia descreve os cenários de validação manual e automatizada para comprovar que a plataforma opera exclusivamente em Português do Brasil.

---

## Pré-requisitos
- Dependências instaladas (`pnpm install`).
- Backend e Frontend em execução local.

---

## Cenário 1: Validação de Inicialização da Interface (Frontend)

1. Abra a aplicação no navegador em `http://localhost:4200` (ou porta configurada).
2. Verifique o cabeçalho superior e a barra lateral de navegação:
   - **Resultado Esperado**:
     - Menus exibem termos em Português (ex: "Calendário", "Configurações", "Mídia", "Postagens").
     - Nenhum botão de seleção de idioma (ícone de globo ou bandeira) é exibido no topo ou no rodapé.
3. Inspecione o cookie do navegador no console de desenvolvedor (`document.cookie`):
   - **Resultado Esperado**: Cookie `i18next=pt`.

---

## Cenário 2: Validação de Formatação Regional (Calendário e Datas)

1. Acesse o módulo de **Calendário**.
2. Observe a exibição dos dias da semana e meses:
   - **Resultado Esperado**: Nomes de dias da semana e meses em português ("Segunda", "Terça", "Janeiro", "Fevereiro", etc.).
3. Abra a janela de agendamento de um novo post:
   - **Resultado Esperado**: O seletor de data exibe o formato `DD/MM/AAAA` e os horários seguem a escala de 24 horas (`00:00` a `23:59`).

---

## Cenário 3: Validação de Notificações e Formulários

1. Tente submeter o formulário de login ou criação de equipe deixando campos obrigatórios em branco.
   - **Resultado Esperado**: Alertas e mensagens de validação apresentados em Português do Brasil.
2. Crie ou agende uma postagem de teste:
   - **Resultado Esperado**: Mensagem flutuante (toast) confirmando o sucesso em Português (ex: "Post agendado com sucesso").

---

## Cenário 4: Validação de E-mails Transacionais

1. Na tela de login, clique em "Esqueceu a senha?".
2. Forneça um e-mail de teste e confirme o envio.
3. Inspecione o log ou caixa de saída do serviço de e-mail configurado:
   - **Resultado Esperado**: O assunto do e-mail recebido é `"Redefinição de senha no Postiz"` e o corpo da mensagem está em Português do Brasil.
