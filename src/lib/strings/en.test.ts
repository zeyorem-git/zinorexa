import { describe, expect, it } from 'vitest';
import { strings } from './en';

describe('en strings', () => {
  it('defines the application name', () => {
    expect(strings.appName).toBe('Zinorexa');
  });
});
