import { expect, test } from 'vitest';

test('placeholder page renders a heading', async () => {
  document.body.innerHTML = '<main id="app"></main>';
  await import('../src/main');
  expect(document.querySelector('h1')?.textContent).toBe('Todos');
});
