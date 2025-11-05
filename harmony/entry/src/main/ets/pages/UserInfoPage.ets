import { UserInfoManager } from '../model/UserInfo';
import { CommonConstants } from '../common/CommonConstants';

@Entry
@Component
struct UserInfoPage {
  @State userInfo: UserInfo = UserInfoManager.getInstance().getUserInfo();
  @State nicknameInput: string = this.userInfo.nickname;

  build() {
    Column() {
      // 标题栏
      Row() {
        Text('用户信息')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 20 })
      }
      .width('100%')
      .height(50)
      .backgroundColor('#f5f5f5')
      .alignItems(VerticalAlign.Center)

      // 头像设置
      Column() {
        Image(this.userInfo.avatar)
          .width(100)
          .height(100)
          .borderRadius(50)
          .margin({ top: 30, bottom: 20 })
          .onClick(() => {
            // TODO: 实现头像选择功能
            console.log('选择头像');
          })

        Text('点击头像更换')
          .fontSize(14)
          .fontColor('#666666')
      }

      // 昵称设置
      Column() {
        Text('昵称')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .margin({ top: 30, bottom: 10, left: 20 })
          .alignSelf(ItemAlign.Start)

        TextInput({ placeholder: '请输入昵称', text: this.nicknameInput })
          .width('90%')
          .height(45)
          .borderRadius(8)
          .backgroundColor('#ffffff')
          .padding({ left: 15 })
          .onChange((value: string) => {
            this.nicknameInput = value;
          })
      }

      // 保存按钮
      Button('保存')
        .width('90%')
        .height(45)
        .borderRadius(8)
        .backgroundColor('#007aff')
        .fontColor('#ffffff')
        .margin({ top: 40 })
        .onClick(() => {
          UserInfoManager.getInstance().updateUserInfo({ nickname: this.nicknameInput });
          this.userInfo = UserInfoManager.getInstance().getUserInfo();
          // 返回上一页
          router.back();
        })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#fafafa')
  }
}