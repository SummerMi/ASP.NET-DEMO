<%@ Control Language="C#" AutoEventWireup="true" CodeFile="PageHeader.ascx.cs" Inherits="PageHeader" %>

<div style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 30px;
            margin-bottom: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);">

    <div style="display: flex; justify-content: space-between; align-items: center;">

        <!-- 左侧：页面标题和时间 -->
        <div>
            <h2 style="margin: 0 0 5px 0; font-size: 24px;">
                <asp:Label ID="lblPageTitle" runat="server" Text="页面标题" />
            </h2>
            <p style="margin: 0; font-size: 14px; opacity: 0.9;">
                📅 <asp:Label ID="lblCurrentTime" runat="server" />
            </p>
        </div>

        <!-- 右侧：返回首页按钮 -->
        <div>
            <asp:HyperLink ID="lnkHome" runat="server"
                           NavigateUrl="~/Default.aspx"
                           Text="🏠 返回首页"
                           style="background: rgba(255,255,255,0.2);
                                  color: white;
                                  padding: 10px 20px;
                                  text-decoration: none;
                                  border-radius: 5px;
                                  border: 2px solid rgba(255,255,255,0.5);
                                  display: inline-block;
                                  transition: all 0.3s;"
                           onmouseover="this.style.background='rgba(255,255,255,0.3)'"
                           onmouseout="this.style.background='rgba(255,255,255,0.2)'" />
        </div>
    </div>

    <!-- 底部：用户控件标识（用于教学演示） -->
    <div style="margin-top: 10px; padding-top: 10px; border-top: 1px solid rgba(255,255,255,0.3);">
        <small style="opacity: 0.7;">
            ⚙️ 这是一个用户控件 (User Control) - PageHeader.ascx
        </small>
    </div>
</div>
