import React from 'react';
import { render } from '@testing-library/react';
import { LanguageComponent } from './language.component';

describe('LanguageComponent', () => {
  it('should render null in single-language PT-BR mode', () => {
    const { container } = render(<LanguageComponent />);
    expect(container.firstChild).toBeNull();
  });
});
