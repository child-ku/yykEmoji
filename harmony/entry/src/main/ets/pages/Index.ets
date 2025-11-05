@Entry
@Component
struct Index {
  build() {
    Column() {
      Text('鸿蒙聊天应用')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 50, bottom: 30 })

      Button('进入聊天室')
        .width('80%')
        .height(50)
        .borderRadius(25)
        .backgroundColor('#007aff')
        .fontColor('#ffffff')
        .margin({ bottom: 20 })
        .onClick(() => {
          router.push({ url: 'pages/ChatRoomPage' });
        })

      Button('用户信息管理')
        .width('80%')
        .height(50)
        .borderRadius(25)
        .backgroundColor('#ffffff')
        .fontColor('#007aff')
        .onClick(() => {
          router.push({ url: 'pages/UserInfoPage' });
        })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#fafafa')
    .justifyContent(FlexAlign.Center)
  }
}