import { defineModule } from '@ohos/hvigor-ohos-plugin';

export default defineModule({
  module: {
    name: 'entry',
    type: 'entry'
  },
  build: {
    arkOptions: {
      tsconfig: './tsconfig.json'
    }
  }
});