---
description: "Lista de tarefas para implementação da funcionalidade de Suporte ao Português do Brasil como Idioma Único"
---

# Tasks: Suporte ao Idioma Português do Brasil como Único Idioma

**Input**: Documentos de design em `specs/001-pt-br-sole-language/`
**Prerequisites**: [plan.md](file:///Users/thalysonwilker/Projects/Ariramba/postiz-app/specs/001-pt-br-sole-language/plan.md), [spec.md](file:///Users/thalysonwilker/Projects/Ariramba/postiz-app/specs/001-pt-br-sole-language/spec.md), [research.md](file:///Users/thalysonwilker/Projects/Ariramba/postiz-app/specs/001-pt-br-sole-language/research.md), [data-model.md](file:///Users/thalysonwilker/Projects/Ariramba/postiz-app/specs/001-pt-br-sole-language/data-model.md), [contracts/](file:///Users/thalysonwilker/Projects/Ariramba/postiz-app/specs/001-pt-br-sole-language/contracts)
**Constituição**: [.specify/memory/constitution.md](file:///Users/thalysonwilker/Projects/Ariramba/postiz-app/.specify/memory/constitution.md) (PT-BR, SDD, Monorepo pnpm, NestJS 3 camadas, Vite/React/Tailwind 3)

## Formato: `- [ ] [ID] [P?] [Story?] Descrição com caminho de arquivo`

- **[P]**: Tarefa paralelizada (arquivos independentes, sem dependências pendentes)
- **[Story]**: História de usuário associada ([US1], [US2], [US3] - apenas nas fases de histórias de usuários)
- Caminhos de arquivo explícitos e exatos em cada tarefa

---

## Phase 1: Setup (Shared Infrastructure)

**Objetivo**: Auditoria de chaves e configuração da infraestrutura compartilhada de i18n para suporte exclusivo ao idioma português.

- [X] T001 Auditar integridade das chaves de tradução em libraries/react-shared-libraries/src/translation/locales/pt/translation.json comparando com o arquivo de referência em libraries/react-shared-libraries/src/translation/locales/en/translation.json
- [X] T002 [P] Atualizar constantes de configuração de internacionalização em libraries/react-shared-libraries/src/translation/i18n.config.ts definindo fallbackLng como 'pt' e vetor languages restrito a ['pt']
- [X] T003 [P] Atualizar configuração do Lingo em i18n.json definindo o idioma de origem e alvo centralizados em 'pt'

---

## Phase 2: Foundational (Blocking Prerequisites)

**Objetivo**: Infraestrutura de inicialização de i18n que bloqueia todas as histórias de usuários.

**⚠️ CRITICAL**: Nenhuma tarefa das histórias de usuários (US1, US2, US3) deve ser executada antes da conclusão desta fase.

- [X] T004 Atualizar inicialização do cliente i18next em libraries/react-shared-libraries/src/translation/i18next.ts para carregar unicamente o dicionário em Português e fixar idioma padrão
- [X] T005 [P] Atualizar serviço de tradução do backend em libraries/react-shared-libraries/src/translation/get.translation.service.backend.ts para resolver fixamente para o idioma 'pt'
- [X] T006 [P] Atualizar hook de resolução do cliente em libraries/react-shared-libraries/src/translation/get.transation.service.client.ts assegurando retorno imediato no locale 'pt'

**Checkpoint**: Fundação de i18n estabelecida — implementação das histórias de usuário desbloqueada.

---

## Phase 3: User Story 1 - Interface e Comunicações Nativas em Português do Brasil (Priority: P1) 🎯 MVP

**Meta**: Disponibilizar 100% dos textos de interface gráfica, mensagens operacionais e e-mails transacionais em Português do Brasil.
**Teste Independente**: Acessar o painel principal, calendário e tela de recuperação de senha; verificar se todos os rótulos, formulários, toasts e mensagens de e-mail geradas estão em Português do Brasil.

### Testes da História de Usuário 1
- [X] T007 [P] [US1] Criar teste unitário em libraries/react-shared-libraries/src/translation/i18n.config.spec.ts para validar que fallbackLng é 'pt' e languages contém exclusivamente 'pt'

### Implementação da História de Usuário 1
- [X] T008 [P] [US1] Traduzir assuntos e corpos dos e-mails de ativação de conta e redefinição de senha em apps/backend/src/services/auth/auth.service.ts conforme contrato specs/001-pt-br-sole-language/contracts/email-templates.contract.md
- [X] T009 [P] [US1] Revisar e complementar chaves faltantes de diálogos, agendamento e feedback em libraries/react-shared-libraries/src/translation/locales/pt/translation.json
- [X] T010 [US1] Garantir que mensagens de notificação e alertas em apps/frontend/src/ consumam as traduções em Português do Brasil via hook useT() sem fallbacks em inglês

**Checkpoint**: História de Usuário 1 (MVP) completa e testável de forma autônoma.

---

## Phase 4: User Story 2 - Definição de Idioma Único e Remoção de Alternância (Priority: P2)

**Meta**: Omitir da interface qualquer seletor, bandeira ou mecanismo de troca de idioma para o usuário final.
**Teste Independente**: Inspecionar cabeçalho, barra lateral e tela de planos/cobrança confirmando a inexistência de seletores ou menus dropdown de idioma.

### Testes da História de Usuário 2
- [X] T011 [P] [US2] Criar teste unitário em apps/frontend/src/components/layout/language.component.spec.tsx para validar que nenhum botão ou seletor de idioma é renderizado

### Implementação da História de Usuário 2
- [X] T012 [P] [US2] Modificar o componente LanguageComponent em apps/frontend/src/components/layout/language.component.tsx para desativar a exibição do seletor visual de idiomas
- [X] T013 [P] [US2] Remover renderização do LanguageComponent na barra de navegação em apps/frontend/src/components/new-layout/layout.component.tsx
- [X] T014 [US2] Remover renderização do LanguageComponent na tela de assinatura em apps/frontend/src/components/billing/first.billing.component.tsx

**Checkpoint**: História de Usuário 2 concluída — interface despoluída e sem mecanismos de troca de idioma.

---

## Phase 5: User Story 3 - Padrões Regionais de Datas, Horários e Números (Priority: P3)

**Meta**: Exibir datas, horários e números nos formatos culturais brasileiros (DD/MM/AAAA, formato 24h e separadores adequados).
**Teste Independente**: Acessar o calendário de publicações e criar um agendamento; verificar se o seletor de data e os horários seguem a convenção brasileira.

### Testes da História de Usuário 3
- [X] T015 [P] [US3] Criar teste unitário em apps/frontend/src/utils/date-format.spec.ts validando que a formatação regional de datas segue DD/MM/AAAA e horários 24h

### Implementação da História de Usuário 3
- [X] T016 [P] [US3] Importar e registrar globalmente o locale 'pt-br' do dayjs no ponto de entrada do frontend em apps/frontend/src/main.tsx
- [X] T017 [US3] Padronizar máscaras de exibição e seleção de datas (DD/MM/AAAA) e horários (24 horas) nos componentes de calendário em apps/frontend/src/components/

**Checkpoint**: História de Usuário 3 concluída — calendário e marcações temporais plenamente adaptados ao Brasil.

---

## Phase 6: Polish & Cross-Cutting Concerns

**Objetivo**: Validação final de build, testes cruzados e conformidade integral com a Constituição.

- [X] T018 Executar validação de lint e compilação do monorepo através de pnpm nx run-many -t lint,build
- [X] T019 Executar os cenários de validação descritos no guia specs/001-pt-br-sole-language/quickstart.md
- [X] T020 Arquivar ou remover arquivos de idiomas não suportados em libraries/react-shared-libraries/src/translation/locales/ garantindo que apenas 'pt' permaneça ativo

---

## Dependências entre Fases e Histórias de Usuário

```mermaid
flowchart TD
    Setup["Phase 1: Setup (T001-T003)"] --> Foundational["Phase 2: Foundational (T004-T006)"]
    Foundational --> US1["Phase 3: US1 - Interface e Comunicações PT-BR (T007-T010) [MVP]"]
    Foundational --> US2["Phase 4: US2 - Remoção de Seletor de Idioma (T011-T014)"]
    Foundational --> US3["Phase 5: US3 - Padrões Regionais de Data e Hora (T015-T017)"]
    US1 --> Polish["Phase 6: Polish & Validação (T018-T020)"]
    US2 --> Polish
    US3 --> Polish
```

- **Phase 1 (Setup)** e **Phase 2 (Foundational)** devem ser concluídas primeiro.
- **US1**, **US2** e **US3** são mutuamente independentes após a Phase 2 e podem ser desenvolvidas em paralelo ou em sequência estrita de prioridade (US1 -> US2 -> US3).
- **Phase 6 (Polish)** depende da conclusão de todas as histórias.

---

## Estratégia de Implementação e MVP

1. **Incremento 1 (MVP)**: Conclusão das Fases 1, 2 e 3 (US1) entrega a plataforma 100% navegável em Português do Brasil com e-mails transacionais traduzidos.
2. **Incremento 2**: Conclusão da Fase 4 (US2) simplifica a interface eliminando controles obsoletos de troca de idioma.
3. **Incremento 3**: Conclusão da Fase 5 (US3) refina a experiência com calendários, datas e horários no formato cultural brasileiro.
4. **Incremento 4**: Conclusão da Fase 6 (Polish) garante validação automatizada e limpeza de pacotes não utilizados.
