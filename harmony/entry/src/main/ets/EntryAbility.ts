import { AbilityConstant, UIAbility, Want } from '@kit.AbilityKit';
import { Window } from '@kit.ArkUI';

export default class EntryAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    console.log('EntryAbility onCreate');
  }

  onDestroy(): void {
    console.log('EntryAbility onDestroy');
  }

  onWindowStageCreate(windowStage: Window.WindowStage): void {
    console.log('EntryAbility onWindowStageCreate');
    windowStage.loadContent('pages/Index', (err, data) => {
      if (err.code) {
        console.error('Failed to load content. Cause: ' + JSON.stringify(err));
        return;
      }
      console.log('Succeeded in loading content. Data: ' + JSON.stringify(data));
    });
  }

  onWindowStageDestroy(): void {
    console.log('EntryAbility onWindowStageDestroy');
  }

  onForeground(): void {
    console.log('EntryAbility onForeground');
  }

  onBackground(): void {
    console.log('EntryAbility onBackground');
  }
}