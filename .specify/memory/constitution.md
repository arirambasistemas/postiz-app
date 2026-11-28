<!--
SYNC IMPACT REPORT
Version change: [CONSTITUTION_VERSION] (template) → 1.0.0 (Ratified)
Modified principles:
- [PRINCIPLE_1_NAME] → I. Idioma Mandatório (PT-BR)
- [PRINCIPLE_2_NAME] → II. Spec-Driven Development (SDD)
- [PRINCIPLE_3_NAME] → III. Arquitetura Estrita (Postiz)
- [PRINCIPLE_4_NAME] → IV. Qualidade e Testabilidade
- [PRINCIPLE_5_NAME] → V. Governança e Soberania
Added sections:
- Restrições e Padrões Técnicos
- Fluxo de Desenvolvimento e Validação
Removed sections:
- None
Templates requiring updates:
- .specify/templates/plan-template.md: ✅ Alinhado (Constitution Check valida os princípios de camadas e SDD)
- .specify/templates/spec-template.md: ✅ Alinhado (Estrutura de requisitos alinhada com PT-BR e rastreabilidade)
- .specify/templates/tasks-template.md: ✅ Alinhado (Categorização de tarefas reflete testes, backend, frontend e libs)
Follow-up TODOs:
- None
-->

# Postiz Constitution

## Core Principles

### I. Idioma Mandatório (PT-BR)
Todo e qualquer artefato produzido no ciclo de vida de desenvolvimento e documentação DEVE ser redigido em Português Brasileiro (PT-BR). Isso inclui a própria constituição, especificações funcionais (`spec.md`), planos de implementação (`plan.md`), listas de tarefas (`tasks.md`), histórias de usuários, critérios de aceitação, checklists e relatórios de análise. Nomes oficiais de comandos (`/speckit-*`), diretórios (`.specify/`, `specs/`), arquivos de contratos técnicos, identificadores de código e variáveis de ambiente são preservados sem tradução.

### II. Spec-Driven Development (SDD)
Nenhuma implementação de funcionalidade, refatoração ou alteração arquitetural DEVE ser iniciada sem especificação aprovada e plano/tarefas alinhados. É obrigatória a rastreabilidade total e bidirecional entre requisitos da especificação, plano técnico, tarefas atômicas e código implementado. Aplica-se estritamente o princípio YAGNI: é proibido implementar funcionalidades, componentes ou abstrações que não foram expressamente solicitados nas especificações.

### III. Arquitetura Estrita (Postiz)
O projeto é um monorepo gerenciado exclusivamente via `pnpm`. Todas as modificações DEVEM respeitar o isolamento das aplicações existentes:
- `apps/backend`: API em NestJS seguindo estritamente as 3 camadas `DTO >> Controller >> Service >> Repository` (ou `DTO >> Controller >> Manager >> Service >> Repository`). A lógica de negócio e serviços compartilhados devem residir primariamente em `libraries/`.
- `apps/orchestrator`: NestJS com Temporal para background jobs, workflows assíncronos e atividades distribuídas.
- `apps/frontend`: Vite + React com Tailwind 3. Não instalar bibliotecas externas de UI via npm; utilizar componentes nativos em `apps/frontend/src/components/ui`. Requisições de dados DEVEM utilizar exclusivamente SWR através do hook `useFetch` de `/libraries/helpers/src/utils/custom.fetch.tsx`.
- `libraries/`: Pacotes reutilizáveis compartilhados entre backend, orchestrator e frontend.

### IV. Qualidade e Testabilidade
Toda nova funcionalidade, alteração em regras de negócio ou novo endpoint DEVE ser acompanhado de testes automatizados (unitários e/ou integração) e validação de contratos de dados. O código deve ser modular, desacoplado, auditável e sem atalhos que violem o isolamento de camadas ou criem dependências circulares.

### V. Governança e Soberania
A constituição é soberana sobre quaisquer práticas informais, convenções locais ou atalhos de desenvolvimento. Toda revisão de código (Pull Request) DEVE verificar conformidade estrita com estes princípios. Violações não justificadas bloqueiam a aprovação e o deploy.

## Restrições e Padrões Técnicos
- **Gerenciador de Dependências**: Uso exclusivo do `pnpm`. Proibido o uso de `npm`, `yarn` ou `bun`.
- **Estilos no Frontend**: Tailwind CSS 3; não utilizar variáveis de cores obsoletas (`--color-custom*`).
- **Comunicação Cliente-Servidor**: Todas as chamadas de dados no frontend devem ser isoladas em hooks dedicados em conformidade com as regras de hooks do React.
- **Camadas de Backend**: É proibido que controllers acessem repositórios diretamente ou executem lógica de persistência sem passar pelo service correspondente.

## Fluxo de Desenvolvimento e Validação
1. **Especificação**: Criação da especificação funcional via `/speckit-specify` detalhando histórias de usuário e critérios de aceitação em PT-BR.
2. **Esclarecimento**: Redução de riscos e desambiguação via `/speckit-clarify` antes do planejamento.
3. **Planejamento**: Elaboração do plano arquitetural via `/speckit-plan`, passando obrigatoriamente pelo gate *Constitution Check*.
4. **Validação de Qualidade**: Geração e verificação de checklist via `/speckit-checklist`.
5. **Detalhamento de Tarefas**: Quebra em tarefas atômicas e ordenadas com dependências explícitas via `/speckit-tasks`.
6. **Análise de Consistência**: Verificação de consistência cruzada entre artefatos via `/speckit-analyze`.
7. **Implementação**: Execução do desenvolvimento estritamente guiado pelas tarefas via `/speckit-implement`.
8. **Convergência**: Avaliação final e alinhamento do código implementado via `/speckit-converge`.

## Governance
Esta constituição só pode ser emendada mediante processo formal de atualização via `/speckit-constitution`. Todas as alterações requerem justificativa, registro de impacto e incremento de versão semântica:
- **MAJOR**: Remoção ou redefinição de princípios fundamentais ou mudanças incompatíveis nas regras de governança.
- **MINOR**: Inclusão de novos princípios, seções ou expansão substancial de diretrizes existentes.
- **PATCH**: Correções textuais, clarificações conceituais e ajustes de formatação sem impacto semântico.

**Version**: 1.0.0 | **Ratified**: 2026-11-28 | **Last Amended**: 2026-11-28
