# Contrato: Configuração de Internacionalização (i18n)

## Identificador
`CONTRACT-I18N-001`

## Escopo
Define o contrato de configuração e consumo do mecanismo de internacionalização compartilhado (`libraries/react-shared-libraries/src/translation`).

---

## Assinatura de Configuração (`i18n.config.ts`)

```typescript
export const fallbackLng = 'pt';
export const languages = ['pt'] as const;
export const defaultNS = 'translation';
export const cookieName = 'i18next';
export const headerName = 'x-i18next-current-language';
```

## Comportamento Esperado do Cliente (`i18next.ts`)

1. **Inicialização**:
   - `supportedLngs`: `['pt']`
   - `fallbackLng`: `'pt'`
   - `lng`: `'pt'`
2. **Carregamento de Recursos**:
   - O backend de recursos DEVE carregar apenas `./locales/pt/translation.json`.
3. **Resolução de Idioma**:
   - `i18next.resolvedLanguage` SEMPRE resolverá para `'pt'`.
   - Mudanças dinâmicas de idioma para qualquer valor diferente de `'pt'` são bloqueadas ou revertidas imediatamente para `'pt'`.
