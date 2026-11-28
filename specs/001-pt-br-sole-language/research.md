# Pesquisa Técnica: Suporte a Português do Brasil como Idioma Único

## Resumo Executivo
Esta pesquisa define as decisões arquiteturais para estabelecer o Português do Brasil (`pt-BR` / `pt`) como o idioma único, exclusivo e definitivo do monorepo Postiz, cobrindo o frontend (Vite/React), bibliotecas compartilhadas (`libraries/react-shared-libraries`), serviços de backend (`apps/backend`) e workflows (`apps/orchestrator`).

---

## Decisão 1: Configuração e Mecanismo de Internacionalização (i18n)

### Contexto
Atualmente, a biblioteca `libraries/react-shared-libraries/src/translation/` utiliza `i18next` configurado com `fallbackLng = 'en'` e um vetor de múltiplos idiomas (`he`, `ru`, `zh`, `fr`, `es`, `pt`, `de`, etc.), com detecção de idioma via cookies e cabeçalhos HTTP.

### Decisão
Fixar o idioma em `pt` (Português do Brasil) como único suportado e fallback obrigatório:
- `fallbackLng = 'pt'`
- `languages = ['pt']`
- No arquivo `i18next.ts`, desativar a detecção dinâmica de outros idiomas ou forçar o carregamento exclusivo do namespace `translation.json` de `locales/pt/`.

### Racional
1. Elimina overhead de carregamento de múltiplos pacotes de tradução desnecessários.
2. Garante que qualquer requisição ou renderização (client-side ou SSR) utilize imediatamente os termos em Português sem estados intermediários ou "flickering" em inglês.
3. Mantém a compatibilidade com todos os componentes existentes que já usam o hook `useT()` ou `t()`.

### Alternativas Consideradas
- *Remover completamente o i18next e chumbar strings no código*: Rejeitado. Quebraria centenas de componentes React existentes que chamam `useT()` e tornaria o código frágil e custoso de refatorar.
- *Manter múltiplos idiomas e apenas trocar o default para pt*: Rejeitado. O requisito explícito do usuário é "como único idioma", exigindo a simplificação e remoção de outros idiomas.

---

## Decisão 2: Desativação do Seletor Visual de Idiomas (UI)

### Contexto
O componente `LanguageComponent` em `apps/frontend/src/components/layout/language.component.tsx` exibe um modal com bandeiras e nomes de países para permitir que o usuário altere o idioma da interface. Ele é renderizado no topo da barra de navegação (`layout.component.tsx`) e na tela de cobrança (`first.billing.component.tsx`).

### Decisão
Desativar a renderização do seletor de idiomas:
- Modificar o `LanguageComponent` para retornar `null` (ou remover as chamadas diretas), garantindo que nenhum botão ou gatilho de modal de troca de idioma seja exibido ao usuário final.

### Racional
1. Alinha a interface visual com a regra de negócio de idioma exclusivo.
2. Não quebra a árvore de componentes onde o `LanguageComponent` já está posicionado.
3. Remove poluição visual e chamadas ao cookie de alternância de idioma.

### Alternativas Consideradas
- *Exibir o seletor com apenas uma opção ("Português") desabilitada*: Rejeitado. Gera ruído visual desnecessário para uma opção que não pode ser alterada.

---

## Decisão 3: Localização de Comunicações e E-mails do Backend

### Contexto
Serviços de backend (especialmente `apps/backend/src/services/auth/auth.service.ts`) contêm textos e assuntos em inglês codificados diretamente em métodos de envio de e-mail (ex: `"Activate your account"`, `"Reset your password"`, mensagens de expiração de token).

### Decisão
Traduzir e padronizar todas as mensagens de e-mails transacionais (ativação de conta, recuperação de senha e convites para equipes) para o Português do Brasil:
- "Activate your account" → "Ative sua conta no Postiz"
- "Reset your password" → "Redefinição de senha no Postiz"
- "Click here to activate your account" → "Clique aqui para ativar sua conta"

### Racional
Garante que a experiência do usuário seja 100% nativa em Português, desde o cadastro até o uso contínuo, cobrindo o canal de e-mail.

### Alternativas Consideradas
- *Criar microsserviço de tradução de e-mails*: Rejeitado por violar o princípio YAGNI; como o idioma é único, os templates e textos transacionais devem ser diretos e objetivos em Português do Brasil.

---

## Decisão 4: Padronização Cultural de Datas, Horários e Números

### Contexto
A plataforma exibe calendários de postagens e relatórios analíticos. O formato padrão em inglês (ex: `MM/DD/YYYY`, 12-hour AM/PM) causa ambiguidade e erros de agendamento para o público brasileiro.

### Decisão
Configurar o `dayjs` com o locale `pt-br` no ponto de entrada do frontend e garantir que a formatação padrão adotada seja `DD/MM/YYYY` e padrão de 24 horas (`HH:mm`).

### Racional
Garante conformidade com o Requisito Funcional RF-005 e com a História de Usuário P3 da especificação.
