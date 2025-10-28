<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Sender.aspx.cs" Inherits="Sender" %>
<%@ Register Src="~/PageHeader.ascx" TagPrefix="uc" TagName="PageHeader" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>5.1.2 服务控件示例 - 发送端（Sender）</title>
    <style>
        body {
            font-family: "Microsoft YaHei", Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
            color: #667eea;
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
        .textbox {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            box-sizing: border-box;
            transition: border-color 0.3s;
        }
        .textbox:focus {
            outline: none;
            border-color: #667eea;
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
        .btn-encrypt {
            background: #667eea;
            color: white;
        }
        .btn-encrypt:hover {
            background: #5568d3;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        .btn-send {
            background: #48bb78;
            color: white;
        }
        .btn-send:hover {
            background: #38a169;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(72, 187, 120, 0.4);
        }
        .result-box {
            background: #f7fafc;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            padding: 15px;
            margin-top: 20px;
            min-height: 60px;
            word-break: break-all;
        }
        .label-result {
            color: #2d3748;
            font-family: 'Courier New', monospace;
            font-size: 14px;
        }
        .info-box {
            background: #e6fffa;
            border-left: 4px solid #38b2ac;
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 4px;
        }
        .info-box p {
            margin: 5px 0;
            color: #234e52;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <!-- 用户控件演示（5.1.2 服务控件 - User Control） -->
            <uc:PageHeader ID="PageHeader1" runat="server"
                           PageTitle="📤 发送端 (Sender.aspx)"
                           ShowHomeLink="true" />

            <h1>📤 消息加密发送端</h1>
            <p class="subtitle">5.1.2 服务控件（Server Controls）示例</p>

            <div class="info-box">
                <p><strong>功能说明：</strong></p>
                <p>① 在文本框中输入消息</p>
                <p>② 点击"Encrypt Now"按钮进行加密</p>
                <p>③ 加密后的消息会显示在下方，并自动保存到Session</p>
                <p>④ 点击"Send to Receiver"跳转到接收端页面进行解密</p>
            </div>

            <div class="form-group">
                <label for="txtInput">请在下面输入要加密的消息：</label>
                <asp:TextBox
                    ID="txtInput"
                    runat="server"
                    CssClass="textbox"
                    placeholder="例如：My password is SuperMan1"
                    Width="100%" />
            </div>

            <div class="form-group">
                <asp:Button
                    ID="btnEncrypt"
                    runat="server"
                    Text="Encrypt Now"
                    CssClass="button btn-encrypt"
                    OnClick="btnEncrypt_Click" />

                <asp:Button
                    ID="btnSend"
                    runat="server"
                    Text="Send to Receiver"
                    CssClass="button btn-send"
                    OnClick="btnSend_Click" />
            </div>

            <div class="form-group">
                <label>加密后的消息（Encrypted Message）：</label>
                <div class="result-box">
                    <asp:Label
                        ID="lblEncryptedMessage"
                        runat="server"
                        CssClass="label-result"
                        Text="加密结果将显示在这里..." />
                </div>
            </div>
        </div>
    </form>
</body>
</html>
