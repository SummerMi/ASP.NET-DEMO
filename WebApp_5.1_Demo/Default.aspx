<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>
<%@ Register Src="~/PageHeader.ascx" TagPrefix="uc" TagName="PageHeader" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>5.1 ASP.NET Web应用示例 - 首页</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: "Microsoft YaHei", Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .container {
            max-width: 900px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 50px;
        }
        h1 {
            color: #667eea;
            text-align: center;
            margin-bottom: 15px;
            font-size: 36px;
        }
        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 40px;
            font-size: 16px;
        }
        .section {
            margin-bottom: 30px;
            padding: 25px;
            background: #f8f9fa;
            border-radius: 12px;
            border-left: 5px solid #667eea;
        }
        .section h2 {
            color: #667eea;
            margin-bottom: 15px;
            font-size: 24px;
        }
        .section p {
            color: #555;
            line-height: 1.8;
            margin-bottom: 12px;
        }
        .features {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin: 30px 0;
        }
        .feature-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }
        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.3);
        }
        .feature-card h3 {
            color: #667eea;
            margin-bottom: 10px;
            font-size: 18px;
        }
        .feature-card ul {
            list-style: none;
            padding-left: 0;
        }
        .feature-card li {
            padding: 5px 0;
            color: #555;
        }
        .feature-card li:before {
            content: "✓ ";
            color: #48bb78;
            font-weight: bold;
            margin-right: 8px;
        }
        .button-group {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 40px;
        }
        .btn {
            padding: 15px 40px;
            border: none;
            border-radius: 10px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s;
            text-align: center;
        }
        .btn-primary {
            background: #667eea;
            color: white;
        }
        .btn-primary:hover {
            background: #5568d3;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }
        .btn-secondary {
            background: #48bb78;
            color: white;
        }
        .btn-secondary:hover {
            background: #38a169;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(72, 187, 120, 0.4);
        }
        .stats {
            display: flex;
            justify-content: space-around;
            margin: 30px 0;
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 10px;
            color: white;
        }
        .stat-item {
            text-align: center;
        }
        .stat-number {
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 5px;
        }
        .stat-label {
            font-size: 14px;
            opacity: 0.9;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <!-- 用户控件演示（5.1.2 服务控件 - User Control） -->
            <uc:PageHeader ID="PageHeader1" runat="server"
                           PageTitle="📚 首页 (Default.aspx)"
                           ShowHomeLink="false" />

            <h1>📚 ASP.NET Web应用示例</h1>
            <p class="subtitle">5.1.1 Web应用的构件 & 5.1.2 服务控件</p>

            <div class="stats">
                <div class="stat-item">
                    <div class="stat-number"><asp:Label ID="lblVisitorCount" runat="server" Text="0" /></div>
                    <div class="stat-label">总访问次数</div>
                </div>
                <div class="stat-item">
                    <div class="stat-number"><asp:Label ID="lblUptime" runat="server" Text="0" /></div>
                    <div class="stat-label">运行天数</div>
                </div>
                <div class="stat-item">
                    <div class="stat-number"><asp:Label ID="lblSessionTime" runat="server" Text="20" /></div>
                    <div class="stat-label">Session超时(分)</div>
                </div>
            </div>

            <div class="section">
                <h2>📖 项目介绍</h2>
                <p>本项目是《面向服务的计算和WEB数据管理》教材第5章5.1节的完整示例，包含：</p>
                <ul style="padding-left: 20px; margin-top: 10px;">
                    <li style="color: #555; margin: 8px 0;">✓ Web应用的基本结构和配置文件（Web.config、Global.asax）</li>
                    <li style="color: #555; margin: 8px 0;">✓ 服务器控件的使用和事件处理机制</li>
                    <li style="color: #555; margin: 8px 0;">✓ Session状态管理和页面间数据传递</li>
                    <li style="color: #555; margin: 8px 0;">✓ 完整的加密/解密消息示例</li>
                </ul>
            </div>

            <div class="features">
                <div class="feature-card">
                    <h3>5.1.1 核心内容</h3>
                    <ul>
                        <li>Web.config配置</li>
                        <li>Global.asax全局事件</li>
                        <li>目录结构（bin、App_Code）</li>
                        <li>配置文件继承规则</li>
                    </ul>
                </div>
                <div class="feature-card">
                    <h3>5.1.2 核心内容</h3>
                    <ul>
                        <li>HTML/Web控件类型</li>
                        <li>事件驱动编程</li>
                        <li>Session状态管理</li>
                        <li>前后台代码分离</li>
                    </ul>
                </div>
            </div>

            <div class="section">
                <h2>🚀 功能演示</h2>
                <p><strong>Sender.aspx（发送端）</strong>：输入消息 → 加密 → 保存到Session → 跳转</p>
                <p><strong>Receiver.aspx（接收端）</strong>：读取Session → 解密消息 → 显示原文</p>
                <p style="margin-top: 15px; color: #f5576c; font-weight: bold;">
                    💡 提示：这个完整流程展示了ASP.NET Web Forms的核心机制！
                </p>
            </div>

            <div class="button-group">
                <a href="Sender.aspx" class="btn btn-primary">
                    📤 开始演示（Sender）
                </a>
                <a href="Receiver.aspx" class="btn btn-secondary">
                    📥 直接到接收端（Receiver）
                </a>
            </div>

            <div style="text-align: center; margin-top: 30px; color: #999; font-size: 14px;">
                <p>Session ID: <asp:Label ID="lblSessionID" runat="server" /></p>
                <p>服务器时间: <asp:Label ID="lblServerTime" runat="server" /></p>
            </div>
        </div>
    </form>
</body>
</html>
