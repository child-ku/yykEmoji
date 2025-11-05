import { defineConfig } from '@ohos/hvigor-ohos-plugin';

export default defineConfig({
  system: {
    os: 'harmony',
    target: 'phone',
    apiVersion: 9
  },
  project: {
    name: 'harmony-chat-app',
    version: '1.0.0'
  },
  modules: {
    entry: {
      type: 'entry',
      srcPath: './entry',
      deps: []
    }
  }
});