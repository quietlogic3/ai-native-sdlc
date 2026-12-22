import { defineConfig } from '@playwright/test';

export default defineConfig({
  testDir: 'e2e',
  use: { baseURL: 'http://localhost:4173/ai-native-sdlc/' },
  webServer: {
    command: 'npm run preview',
    url: 'http://localhost:4173/ai-native-sdlc/',
    reuseExistingServer: false,
  },
});
