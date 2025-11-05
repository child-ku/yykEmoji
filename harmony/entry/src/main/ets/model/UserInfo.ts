export interface UserInfo {
  userId: string;
  nickname: string;
  avatar: string;
  status: string;
}

export class UserInfoManager {
  private static instance: UserInfoManager;
  private userInfo: UserInfo;

  private constructor() {
    this.userInfo = {
      userId: 'user_001',
      nickname: '默认用户',
      avatar: 'https://via.placeholder.com/100',
      status: '在线'
    };
  }

  public static getInstance(): UserInfoManager {
    if (!UserInfoManager.instance) {
      UserInfoManager.instance = new UserInfoManager();
    }
    return UserInfoManager.instance;
  }

  public getUserInfo(): UserInfo {
    return this.userInfo;
  }

  public updateUserInfo(updates: Partial<UserInfo>): void {
    this.userInfo = { ...this.userInfo, ...updates };
  }
}