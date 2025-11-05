import { ChatMessageManager } from '../model/ChatMessage';
import { UserInfoManager } from '../model/UserInfo';
import { EmojiPicker } from '../components/EmojiPicker';

@Entry
@Component
struct ChatRoomPage {
  @State messages: ChatMessage[] = ChatMessageManager.getInstance().getMessages();
  @State inputContent: string = '';
  @State showEmojiPicker: boolean = false;
  scroller: Scroller = new Scroller();

  build() {
    Column() {
      // 标题栏
      Row() {
        Text('聊天室')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 20 })
        Blank()
        Button() {
          Image(UserInfoManager.getInstance().getUserInfo().avatar)
            .width(35)
            .height(35)
            .borderRadius(17.5)
        }
        .width(45)
        .height(45)
        .borderRadius(22.5)
        .backgroundColor('#ffffff')
        .margin({ right: 20 })
        .onClick(() => {
          router.push({ url: 'pages/UserInfoPage' });
        })
      }
      .width('100%')
      .height(50)
      .backgroundColor('#f5f5f5')
      .alignItems(VerticalAlign.Center)

      // 聊天消息列表
      List({ scroller: this.scroller, initialIndex: this.messages.length - 1 }) {
        ForEach(this.messages, (message: ChatMessage) => {
          ListItem() {
            Row() {
              if (message.isSelf) {
                Blank()
                Column() {
                  Text(message.content)
                    .fontSize(16)
                    .padding(12)
                    .backgroundColor('#007aff')
                    .fontColor('#ffffff')
                    .borderRadius(18)
                    .maxWidth('70%')
                    .textAlign(TextAlign.Start)
                  Text(this.formatTime(message.timestamp))
                    .fontSize(12)
                    .fontColor('#666666')
                    .margin({ top: 5, right: 5 })
                    .alignSelf(ItemAlign.End)
                }
                .margin({ right: 15, top: 10 })
                Image(message.senderAvatar)
                  .width(40)
                  .height(40)
                  .borderRadius(20)
                  .margin({ right: 10 })
              } else {
                Image(message.senderAvatar)
                  .width(40)
                  .height(40)
                  .borderRadius(20)
                  .margin({ left: 10 })
                Column() {
                  Text(message.senderName)
                    .fontSize(14)
                    .fontColor('#333333')
                    .margin({ bottom: 5 })
                  Text(message.content)
                    .fontSize(16)
                    .padding(12)
                    .backgroundColor('#ffffff')
                    .fontColor('#333333')
                    .borderRadius(18)
                    .maxWidth('70%')
                    .textAlign(TextAlign.Start)
                  Text(this.formatTime(message.timestamp))
                    .fontSize(12)
                    .fontColor('#666666')
                    .margin({ top: 5, left: 5 })
                    .alignSelf(ItemAlign.Start)
                }
                .margin({ left: 15, top: 10 })
                Blank()
              }
            }
            .width('100%')
          }
        }, (message: ChatMessage) => message.messageId)
      }
      .width('100%')
      .flexGrow(1)
      .backgroundColor('#fafafa')
      .onScrollIndex((start: number, end: number) => {
        console.log('Scroll index: ' + start + ' - ' + end);
      })

      // 表情选择器
      if (this.showEmojiPicker) {
        EmojiPicker({
          onEmojiSelect: (emoji: string) => {
            this.inputContent += emoji;
          },
          onEmojiDelete: () => {
            if (this.inputContent.length > 0) {
              this.inputContent = this.inputContent.slice(0, -1);
            }
          }
        })
        .width('100%')
        .height(200)
      }

      // 输入区域
      Row() {
        Button() {
          Image($r('app.media.emoji_icon'))
            .width(25)
            .height(25)
        }
        .width(45)
        .height(45)
        .borderRadius(22.5)
        .backgroundColor('#ffffff')
        .margin({ left: 10 })
        .onClick(() => {
          this.showEmojiPicker = !this.showEmojiPicker;
        })

        TextInput({ placeholder: '请输入消息', text: this.inputContent })
          .width('70%')
          .height(45)
          .borderRadius(22.5)
          .backgroundColor('#ffffff')
          .padding({ left: 15, right: 15 })
          .onChange((value: string) => {
            this.inputContent = value;
          })

        Button('发送')
          .width(70)
          .height(45)
          .borderRadius(22.5)
          .backgroundColor('#007aff')
          .fontColor('#ffffff')
          .margin({ right: 10 })
          .onClick(() => {
            if (this.inputContent.trim() !== '') {
              ChatMessageManager.getInstance().sendMessage(this.inputContent);
              this.messages = ChatMessageManager.getInstance().getMessages();
              this.inputContent = '';
              // 滚动到底部
              this.scroller.scrollToIndex(this.messages.length - 1);
            }
          })
      }
      .width('100%')
      .height(60)
      .padding({ top: 5, bottom: 5 })
      .backgroundColor('#f5f5f5')
      .alignItems(VerticalAlign.Center)
    }
    .width('100%')
    .height('100%')
  }

  private formatTime(timestamp: number): string {
    const date = new Date(timestamp);
    const hours = date.getHours().toString().padStart(2, '0');
    const minutes = date.getMinutes().toString().padStart(2, '0');
    return `${hours}:${minutes}`;
  }
}