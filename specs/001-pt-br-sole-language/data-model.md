# Modelo de Dados e Entidades: Suporte a Português do Brasil como Idioma Único

## Visão Geral
Este documento descreve as entidades lógicas, estruturas de dados de configuração e dicionários que suportam o idioma único Português do Brasil no Postiz.

---

## 1. Entidade: Configuração Regional (`LocaleConfig`)

Representa as definições fixas de localidade consumidas pelo cliente e pelo servidor.

| Campo | Tipo | Descrição | Regra de Validação |
| :--- | :--- | :--- | :--- |
| `fallbackLanguage` | `string` | Idioma de fallback obrigatório | Fixo em `'pt'` |
| `supportedLanguages` | `string[]` | Vetor de idiomas aceitos pelo sistema | Exclusivamente `['pt']` |
| `defaultNamespace` | `string` | Namespace primário de tradução | Fixo em `'translation'` |
| `dateFormat` | `string` | Máscara de formatação de data | `'DD/MM/YYYY'` |
| `timeFormat` | `string` | Máscara de formatação de hora | `'HH:mm'` (24 horas) |
| `cookieName` | `string` | Nome do cookie de persistência | `'i18next'` |

### Transições de Estado
- Não aplicável. A configuração é estática e imutável durante o ciclo de vida da aplicação.

---

## 2. Entidade: Catálogo de Traduções (`TranslationCatalog`)

Representa o dicionário consolidado de mensagens do sistema, estruturado em pares de chave e valor semânticos.

| Campo | Tipo | Descrição | Regra de Validação |
| :--- | :--- | :--- | :--- |
| `key` | `string` | Identificador semântico do termo/mensagem (ex: `save`, `calendar`, `post_scheduled`) | Não vazio, snake_case |
| `value` | `string` | Texto descritivo traduzido em Português do Brasil | Não vazio, sem termos residuais em outros idiomas |

### Regras de Negócio e Integridade
- Todas as chaves utilizadas na interface gráfica devem possuir uma correspondência com valor válido em `locales/pt/translation.json`.
- É vedada a existência de valores em inglês ou caracteres de fallback desordenados.

---

## 3. Entidade: Notificação Transacional por E-mail (`TransactionalNotification`)

Representa mensagens de e-mail enviadas pelo backend em fluxos de autenticação, convites e alertas.

| Campo | Tipo | Descrição | Regra de Validação |
| :--- | :--- | :--- | :--- |
| `recipientEmail` | `string` | Endereço de destino | E-mail válido |
| `subject` | `string` | Linha de assunto do e-mail | Redigido em Português do Brasil |
| `htmlBody` | `string` | Conteúdo formatado da mensagem | Textos, botões e instruções exclusivamente em PT-BR |
| `language` | `string` | Identificador de idioma do e-mail | Fixo em `'pt'` |
