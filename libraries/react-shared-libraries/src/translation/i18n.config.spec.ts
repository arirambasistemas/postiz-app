import { fallbackLng, languages, defaultNS, cookieName } from './i18n.config';

describe('i18n configuration', () => {
  it('should have fallbackLng set to pt (Portuguese)', () => {
    expect(fallbackLng).toBe('pt');
  });

  it('should support exclusively pt (single-language)', () => {
    expect(languages).toEqual(['pt']);
  });

  it('should use translation as default namespace', () => {
    expect(defaultNS).toBe('translation');
  });

  it('should use i18next cookie name', () => {
    expect(cookieName).toBe('i18next');
  });
});
