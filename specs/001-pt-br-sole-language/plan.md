# Implementation Plan: Suporte ao Idioma Português do Brasil como Único Idioma

**Branch**: `001-pt-br-sole-language` | **Date**: 2026-11-28 | **Spec**: [specs/001-pt-br-sole-language/spec.md](file:///Users/thalysonwilker/Projects/Ariramba/postiz-app/specs/001-pt-br-sole-language/spec.md)

**Input**: Especificação funcional de `specs/001-pt-br-sole-language/spec.md`

## Summary

O objetivo desta funcionalidade é consolidar o Português do Brasil (`pt-BR`) como o idioma único, exclusivo e oficial em toda a plataforma Postiz. A abordagem técnica consiste em:
1. Fixar a biblioteca de internacionalização (`libraries/react-shared-libraries/src/translation`) para suportar e carregar unicamente o idioma `pt`.
2. Desativar a renderização do seletor visual de idiomas (`LanguageComponent`) no layout e nas telas de assinatura/configurações.
3. Padronizar as mensagens transacionais e assuntos de e-mails emitidos pelo backend (`apps/backend/src/services/auth/auth.service.ts`) para o Português do Brasil.
4. Assegurar a formatação regional brasileira de calendários, datas (`DD/MM/AAAA`) e horários (`24h`) através da configuração de localização do `dayjs`.

## Technical Context

**Language/Version**: TypeScript 5.x / Node.js 20+
**Primary Dependencies**: React 18, Vite, NestJS, i18next, react-i18next, dayjs, Mantine, Tailwind CSS 3, Temporal
**Storage**: PostgreSQL (Prisma ORM), Redis
**Testing**: Jest / Vitest
**Target Platform**: Web (Desktop & Mobile responsivo)
**Project Type**: Monorepo gerenciado via pnpm (`apps/frontend`, `apps/backend`, `apps/orchestrator`, `libraries/`)
**Performance Goals**: Carregamento imediato do dicionário de termos em PT-BR (<50ms), eliminando transferências de rede e processamento de arquivos de idiomas não utilizados.
**Constraints**:
- Conformidade estrita com as 3 camadas do NestJS no backend (`DTO >> Controller >> Service >> Repository`).
- Manutenção da compatibilidade do hook `useT()` em todos os componentes React existentes.
- Ausência total de controles de alternância de idioma para o usuário final.
- Toda a documentação e artefatos de planejamento redigidos em Português Brasileiro (PT-BR).
**Scale/Scope**: Módulo compartilhado de i18n em `libraries/`, componentes de layout do frontend e serviços de autenticação por e-mail no backend.

## Constitution Check

*GATE: Avaliação de conformidade com a Constituição v1.0.0 antes do detalhamento de tarefas.*

1. **Princípio I (Idioma Mandatório PT-BR)**: ✅ APROVADO. A funcionalidade consagra o PT-BR em nível de sistema e todos os artefatos de design foram produzidos em Português do Brasil.
2. **Princípio II (Spec-Driven Development - SDD)**: ✅ APROVADO. Planejamento 100% rastreável aos requisitos da especificação (`RF-001` a `RF-007` e critérios `CS-001` a `CS-004`).
3. **Princípio III (Arquitetura Estrita do Postiz)**: ✅ APROVADO. Utilização exclusiva do `pnpm`, alterações no frontend restritas a componentes e bibliotecas compartilhadas, e no backend sem violar isolamento de camadas.
4. **Princípio IV (Qualidade e Testabilidade)**: ✅ APROVADO. Definição de testes unitários para a configuração de internacionalização e contratos de mensagens.
5. **Princípio V (Governança e Soberania)**: ✅ APROVADO. Todos os gates foram superados sem concessões arquiteturais.

## Project Structure

### Documentation (this feature)

```text
specs/001-pt-br-sole-language/
├── spec.md              # Especificação funcional aprovada
├── plan.md              # Este plano de implementação técnica
├── research.md          # Decisões arquiteturais e de bibliotecas (Fase 0)
├── data-model.md        # Entidades e configurações de localidade (Fase 1)
├── quickstart.md        # Guia de validação ponta a ponta (Fase 1)
├── contracts/           # Contratos de interface e templates (Fase 1)
│   ├── i18n-config.contract.md
│   └── email-templates.contract.md
├── checklists/
│   └── requirements.md  # Checklist de validação de requisitos
└── tasks.md             # Lista de tarefas atômicas (Fase 2 - gerada via /speckit-tasks)
```

### Source Code (repository root)

```text
apps/
├── frontend/
│   └── src/
│       ├── components/
│       │   ├── layout/
│       │   │   └── language.component.tsx       # Desativação da renderização do seletor
│       │   ├── new-layout/
│       │   │   └── layout.component.tsx         # Layout principal sem alternador de idioma
│       │   └── billing/
│       │       └── first.billing.component.tsx  # Tela de cobrança sem seletor
│       └── main.tsx                             # Configuração regional do dayjs ('pt-br')
└── backend/
    └── src/
        └── services/
            └── auth/
                └── auth.service.ts              # E-mails de ativação e redefinição em PT-BR
libraries/
└── react-shared-libraries/
    └── src/
        └── translation/
            ├── i18n.config.ts                   # Idioma único 'pt' e fallback 'pt'
            ├── i18next.ts                       # Inicialização exclusiva do locale 'pt'
            └── locales/
                └── pt/
                    └── translation.json         # Dicionário consolidado em Português do Brasil
```

---

## Fases do Planejamento

### Fase 0: Pesquisa e Decisões Técnicas (Concluída)
- Decisões consolidadas em [research.md](file:///Users/thalysonwilker/Projects/Ariramba/postiz-app/specs/001-pt-br-sole-language/research.md):
  - Fixação de `fallbackLng: 'pt'` e `languages: ['pt']`.
  - Desativação do seletor de idiomas via retorno seguro no `LanguageComponent`.
  - Tradução dos templates e assuntos transacionais em `auth.service.ts`.
  - Configuração do `dayjs` com `pt-br` para calendários e formatações temporais.

### Fase 1: Design e Contratos (Concluída)
- Entidades modeladas em [data-model.md](file:///Users/thalysonwilker/Projects/Ariramba/postiz-app/specs/001-pt-br-sole-language/data-model.md).
- Contratos definidos em:
  - [contracts/i18n-config.contract.md](file:///Users/thalysonwilker/Projects/Ariramba/postiz-app/specs/001-pt-br-sole-language/contracts/i18n-config.contract.md)
  - [contracts/email-templates.contract.md](file:///Users/thalysonwilker/Projects/Ariramba/postiz-app/specs/001-pt-br-sole-language/contracts/email-templates.contract.md)
- Guia de validação criado em [quickstart.md](file:///Users/thalysonwilker/Projects/Ariramba/postiz-app/specs/001-pt-br-sole-language/quickstart.md).
