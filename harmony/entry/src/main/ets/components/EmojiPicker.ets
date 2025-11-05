import { EmojiUtil } from '../../../library/src/main/java/com/tb/emoji/EmojiUtil';

@Component
struct EmojiPicker {
  private onEmojiSelect: (emoji: string) => void;
  private onEmojiDelete: () => void;

  constructor(params: { onEmojiSelect: (emoji: string) => void; onEmojiDelete: () => void }) {
    this.onEmojiSelect = params.onEmojiSelect;
    this.onEmojiDelete = params.onEmojiDelete;
  }

  build() {
    Column() {
      // 表情分类标签
      Row() {
        Text('最近')
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .margin({ left: 20, right: 30 })
          .onClick(() => {
            // TODO: 切换到最近使用的表情
          })
        Text('表情')
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .margin({ right: 30 })
          .onClick(() => {
            // TODO: 切换到所有表情
          })
        Text('收藏')
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .onClick(() => {
            // TODO: 切换到收藏的表情
          })
      }
      .width('100%')
      .height(40)
      .backgroundColor('#ffffff')
      .alignItems(VerticalAlign.Center)

      // 表情列表
      Grid() {
        ForEach(EmojiUtil.getEmojiList(), (emoji: Emoji) => {
          GridItem() {
            Button() {
              Image($r('app.media.' + this.getEmojiResName(emoji.getImageUri())))
                .width(35)
                .height(35)
            }
            .width(45)
            .height(45)
            .borderRadius(8)
            .backgroundColor('#ffffff')
            .onClick(() => {
              this.onEmojiSelect(emoji.getContent());
            })
          }
        }, (emoji: Emoji) => emoji.getContent())

        // 删除按钮
        GridItem() {
          Button() {
            Image($r('app.media.face_delete'))
              .width(35)
              .height(35)
          }
          .width(45)
          .height(45)
          .borderRadius(8)
          .backgroundColor('#ffffff')
          .onClick(() => {
            this.onEmojiDelete();
          })
        }
      }
      .width('100%')
      .height(160)
      .backgroundColor('#f5f5f5')
      .columnsTemplate('1fr 1fr 1fr 1fr 1fr 1fr 1fr')
      .rowsTemplate('1fr 1fr 1fr')
      .columnsGap(10)
      .rowsGap(10)
      .padding(10)
    }
  }

  private getEmojiResName(resId: number): string {
    // TODO: 实现资源ID到资源名称的转换
    return 'd_hehe';
  }
}