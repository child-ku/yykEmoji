export interface ChatMessage {
  messageId: string;
  senderId: string;
  senderName: string;
  senderAvatar: string;
  content: string;
  timestamp: number;
  isSelf: boolean;
}

export class ChatMessageManager {
  private static instance: ChatMessageManager;
  private messages: ChatMessage[];

  private constructor() {
    this.messages = [
      {
        messageId: 'msg_001',
        senderId: 'user_002',
        senderName: '小明',
        senderAvatar: 'https://via.placeholder.com/50',
        content: '你好！',
        timestamp: Date.now() - 3600000,
        isSelf: false
      },
      {
        messageId: 'msg_002',
        senderId: 'user_001',
        senderName: '默认用户',
        senderAvatar: 'https://via.placeholder.com/50',
        content: '你好啊！',
        timestamp: Date.now() - 3500000,
        isSelf: true
      }
    ];
  }

  public static getInstance(): ChatMessageManager {
    if (!ChatMessageManager.instance) {
      ChatMessageManager.instance = new ChatMessageManager();
    }
    return ChatMessageManager.instance;
  }

  public getMessages(): ChatMessage[] {
    return this.messages;
  }

  public sendMessage(content: string): void {
    const userInfo = UserInfoManager.getInstance().getUserInfo();
    const newMessage: ChatMessage = {
      messageId: 'msg_' + Date.now(),
      senderId: userInfo.userId,
      senderName: userInfo.nickname,
      senderAvatar: userInfo.avatar,
      content: content,
      timestamp: Date.now(),
      isSelf: true
    };
    this.messages.push(newMessage);
  }

  public receiveMessage(content: string): void {
    const newMessage: ChatMessage = {
      messageId: 'msg_' + Date.now(),
      senderId: 'user_002',
      senderName: '小明',
      senderAvatar: 'https://via.placeholder.com/50',
      content: content,
      timestamp: Date.now(),
      isSelf: false
    };
    this.messages.push(newMessage);
  }
}