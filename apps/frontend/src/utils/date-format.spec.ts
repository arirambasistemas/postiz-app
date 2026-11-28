import dayjs from 'dayjs';
import 'dayjs/locale/pt-br';

describe('Brazilian Date and Time Formatting', () => {
  beforeAll(() => {
    dayjs.locale('pt-br');
  });

  it('should format dates in DD/MM/YYYY format', () => {
    const date = dayjs('2026-11-28T14:30:00Z');
    expect(date.format('DD/MM/YYYY')).toBe('28/11/2026');
  });

  it('should format times in 24-hour HH:mm format', () => {
    const date = dayjs('2026-11-28T14:30:00');
    expect(date.format('HH:mm')).toBe('14:30');
  });

  it('should return day names in Portuguese', () => {
    // 2026-11-28 is a Saturday (sábado)
    const date = dayjs('2026-11-28');
    expect(date.format('dddd').toLowerCase()).toContain('sábado');
  });

  it('should return month names in Portuguese', () => {
    const date = dayjs('2026-11-28');
    expect(date.format('MMMM').toLowerCase()).toBe('novembro');
  });
});
