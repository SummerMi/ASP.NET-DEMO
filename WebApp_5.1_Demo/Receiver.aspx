<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Receiver.aspx.cs" Inherits="Receiver" %>
<%@ Register Src="~/PageHeader.ascx" TagPrefix="uc" TagName="PageHeader" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>5.1.2 服务控件示例 - 接收端（Receiver）</title>
    <style>
        body {
            font-family: "Microsoft YaHei", Arial, sans-serif;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            margin: 0;
            padding: 40px;
            min-height: 100vh;
        }
        .container {
            max-width: 700px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            padding: 40px;
        }
        h1 {
            color: #f5576c;
            text-align: center;
            margin-bottom: 10px;
        }
        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
            font-size: 14px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: bold;
        }
        .result-box {
            background: #f7fafc;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            padding: 15px;
            min-height: 60px;
            word-break: break-all;
        }
        .label-result {
            color: #2d3748;
            font-family: 'Courier New', monospace;
            font-size: 14px;
        }
        .button {
            padding: 12px 30px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
            margin-right: 10px;
        }
        .btn-decrypt {
            background: #f5576c;
            color: white;
        }
        .btn-decrypt:hover {
            background: #e14658;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(245, 87, 108, 0.4);
        }
        .btn-back {
            background: #718096;
            color: white;
        }
        .btn-back:hover {
            background: #4a5568;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(113, 128, 150, 0.4);
        }
        .info-box {
            background: #fef5e7;
            border-left: 4px solid #f39c12;
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 4px;
        }
        .info-box p {
            margin: 5px 0;
            color: #7d6608;
            font-size: 14px;
        }
        .session-info {
            background: #e8f5e9;
            border: 1px solid #c8e6c9;
            border-radius: 8px;
            padding: 12px;
            margin-bottom: 20px;
            font-size: 13px;
            color: #2e7d32;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <!-- 用户控件演示（5.1.2 服务控件 - User Control） -->
            <uc:PageHeader ID="PageHeader1" runat="server"
                           PageTitle="📥 接收端 (Receiver.aspx)"
                           ShowHomeLink="true" />

            <h1>📥 消息接收解密端</h1>
            <p class="subtitle">5.1.2 服务控件（Server Controls）示例</p>

            <div class="info-box">
                <p><strong>功能说明：</strong></p>
                <p>① 页面自动从Session中获取加密的消息</p>
                <p>② 点击"Decrypt Now"按钮进行解密</p>
                <p>③ 解密后的原始消息会显示在下方</p>
                <p>④ 点击"返回发送端"可以回到Sender页面</p>
            </div>

            <asp:Panel ID="pnlSessionInfo" runat="server" CssClass="session-info" Visible="false">
                <strong>📦 Session信息：</strong><br />
                <asp:Label ID="lblSessionInfo" runat="server" />
            </asp:Panel>

            <div class="form-group">
                <label>接收到的加密消息（The message received）：</label>
                <div class="result-box">
                    <asp:Label
                        ID="lblMessageReceived"
                        runat="server"
                        CssClass="label-result"
                        Text="正在从Session获取消息..." />
                </div>
            </div>

            <div class="form-group">
                <asp:Button
                    ID="btnDecrypt"
                    runat="server"
                    Text="Decrypt Now"
                    CssClass="button btn-decrypt"
                    OnClick="btnDecrypt_Click" />

                <asp:Button
                    ID="btnBack"
                    runat="server"
                    Text="返回发送端"
                    CssClass="button btn-back"
                    OnClick="btnBack_Click" />
            </div>

            <div class="form-group">
                <label>解密后的消息（Decrypted Message）：</label>
                <div class="result-box">
                    <asp:Label
                        ID="lblMessageDecrypted"
                        runat="server"
                        CssClass="label-result"
                        Text="点击上方按钮进行解密..." />
                </div>
            </div>
        </div>
    </form>
</body>
</html>
