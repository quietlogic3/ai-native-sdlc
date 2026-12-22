import { defineConfig } from 'vitest/config';

// GitHub Pages serves the site under /<repo>/. With a custom domain, set BASE_PATH=/.
export default defineConfig({
  base: process.env.BASE_PATH ?? '/ai-native-sdlc/',
  test: { include: ['tests/**/*.test.ts'], environment: 'jsdom' },
});
