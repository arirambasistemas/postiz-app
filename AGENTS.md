# Diretrizes do Projeto Postiz: GitHub Spec Kit e Spec-Driven Development (SDD)

## 1. Padrão de Idioma (PT-BR)
- Todas as interações com o usuário e todos os artefatos de documentação, governança e planejamento DEVEM ser gerados em Português Brasileiro (PT-BR).
- Esta obrigatoriedade aplica-se a:
  - Constituição do projeto (`.specify/memory/constitution.md`)
  - Especificações funcionais (`spec.md`)
  - Planos de implementação (`plan.md`)
  - Listas de tarefas (`tasks.md`)
  - Histórias de usuários (User Stories)
  - Critérios de aceitação (Acceptance Criteria)
  - Requisitos funcionais e não funcionais
  - Checklists de validação e qualidade (`checklist.md`)
  - Relatórios de análise e consistência cruzada (`analyze.md`)
  - Documentação técnica e comentários explicativos
  - Perguntas de esclarecimento geradas pelos comandos (ex: `/speckit-clarify`)
  - Respostas dos agentes no chat
- Utilizar Markdown semântico, linguagem técnica, concisa, objetiva e de fácil compreensão humana.
- **Preservação de Termos Técnicos**: Preservar nomes oficiais de comandos (`/speckit-*`), diretórios (`.specify/`, `.agents/`, `specs/`), arquivos (`constitution.md`, `spec.md`, `plan.md`, `tasks.md`), variáveis de ambiente, nomes de bibliotecas/pacotes, rotas de API, identificadores de código, chaves JSON/YAML e metadados de frontmatter do Spec Kit. Não traduzir elementos estruturais ou contratos técnicos internos que possam comprometer o funcionamento das ferramentas.

## 2. Princípios de Spec-Driven Development (SDD)
- **Especificação antes de Implementação**: Nenhuma implementação de funcionalidade deve ser iniciada sem especificação aprovada e plano/tarefas alinhados.
- **Rastreabilidade Total**: Garantir rastreabilidade estrita entre requisitos da especificação, plano arquitetural, itens da lista de tarefas e código implementado.
- **Não proliferação de escopo (YAGNI)**: Não implementar funcionalidades, abstrações ou componentes que não foram expressamente solicitados nas especificações.
- **Compatibilidade com Spec Kit**: Manter conformidade com a estrutura de diretórios e convenções do GitHub Spec Kit (`.specify/`, `.agents/skills/`), facilitando atualizações futuras.

## 3. Arquitetura do Projeto (Postiz)
- **Monorepo**: Gerenciado exclusivamente com `pnpm`. Nunca utilize outro gerenciador de dependências.
- **Estrutura de Pastas**:
  - `apps/backend`: API em NestJS (3 camadas estritas: DTO >> Controller >> Service >> Repository; ou DTO >> Controller >> Manager >> Service >> Repository). Maior parte da lógica de servidor deve residir em `libraries/` e libs compartilhadas.
  - `apps/orchestrator`: Temporal para background jobs/workflows (NestJS).
  - `apps/frontend`: Vite + React. Não instalar componentes de UI via npmjs; construir componentes nativos e reutilizar os existentes em `apps/frontend/src/components/ui`. Estilos com Tailwind 3 (consultar `colors.scss`, `global.scss`, `tailwind.config.js`). Requisições de dados exclusivamente via SWR (`useFetch` de `/libraries/helpers/src/utils/custom.fetch.tsx`).
  - `libraries/`: Serviços e utilitários compartilhados entre backend, orchestrator e frontend.
- **Preservação Arquitetural**: Qualquer especificação e implementação deve respeitar rigorosamente essas convenções arquiteturais existentes.

## 4. Comandos Disponíveis do Spec Kit no Antigravity
- `/speckit-constitution`: Definir ou atualizar os princípios e governança do projeto.
- `/speckit-specify`: Criar especificação de uma nova funcionalidade a partir de descrição em linguagem natural.
- `/speckit-clarify`: Identificar e esclarecer ambiguidades na especificação antes do planejamento.
- `/speckit-plan`: Elaborar o plano de implementação técnica e arquitetural da funcionalidade.
- `/speckit-checklist`: Gerar checklist de critérios e qualidade para os requisitos.
- `/speckit-tasks`: Quebrar o plano em tarefas atômicas e ordenadas com dependências claras.
- `/speckit-analyze`: Relatório de consistência e alinhamento entre constituição, especificação, plano e tarefas.
- `/speckit-implement`: Executar a implementação estritamente guiada pela lista de tarefas.
- `/speckit-converge`: Avaliar a base de código e adicionar trabalho restante como tarefas.
- `/speckit-taskstoissues`: Exportar tarefas geradas para issues no GitHub.
