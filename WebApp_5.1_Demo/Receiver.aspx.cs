using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

/*
 * ===========================================
 * 5.1.2 服务控件示例 - Receiver 后台代码
 * ===========================================
 * 这个页面演示了：
 * 1. 如何从Session中读取数据
 * 2. 如何进行空值判断（避免Session为空导致错误）
 * 3. 如何使用Label控件显示信息
 * 4. 页面加载事件（Page_Load）的使用
 */

/// <summary>
/// Receiver页面后台代码类
/// 继承自System.Web.UI.Page
/// </summary>
public partial class Receiver : System.Web.UI.Page
{
    /// <summary>
    /// 页面加载事件
    /// 在页面每次加载时都会执行
    /// 这里用于从Session中获取加密的消息
    /// </summary>
    protected void Page_Load(object sender, EventArgs e)
    {
        // IsPostBack 判断是否是第一次加载页面
        if (!IsPostBack)
        {
            // 1. 尝试从Session中获取加密的消息
            // 使用 "as string" 进行安全的类型转换
            // 如果Session["msgEncoded"]为null，则msg也为null（不会抛出异常）
            string encryptedMsg = Session["msgEncoded"] as string;

            // 2. 判断Session中是否有数据
            // 正确的判空方式：直接检查键值是否为null
            // ❌ 错误方式：Session.Count == 0（不可靠）
            if (string.IsNullOrEmpty(encryptedMsg))
            {
                // Session中没有数据
                lblMessageReceived.Text = "❌ 没有接收到消息！\n\n可能的原因：\n1. 没有从Sender页面发送消息\n2. Session已过期\n3. 直接访问了此页面";
                lblMessageReceived.ForeColor = System.Drawing.Color.Red;

                // 禁用解密按钮
                btnDecrypt.Enabled = false;
            }
            else
            {
                // Session中有数据，显示加密的消息
                lblMessageReceived.Text = encryptedMsg;
                lblMessageReceived.ForeColor = System.Drawing.Color.Green;

                // 显示Session相关信息（用于学习理解）
                DisplaySessionInfo();
            }
        }
    }

    /// <summary>
    /// "Decrypt Now" 按钮点击事件
    /// 将Session中的加密消息进行解密
    /// </summary>
    /// <param name="sender">事件发送者（按钮本身）</param>
    /// <param name="e">事件参数</param>
    protected void btnDecrypt_Click(object sender, EventArgs e)
    {
        try
        {
            // 1. 再次从Session中获取加密的消息
            string encryptedMsg = Session["msgEncoded"] as string;

            // 2. 判空处理（防御性编程）
            if (string.IsNullOrEmpty(encryptedMsg))
            {
                lblMessageDecrypted.Text = "❌ 错误：没有可解密的消息！Session可能已过期。";
                lblMessageDecrypted.ForeColor = System.Drawing.Color.Red;
                return;
            }

            // 3. 创建解密服务对象
            Encryptor.Service decryptService = new Encryptor.Service();

            // 4. 调用解密方法
            string decryptedMessage = decryptService.Decrypt(encryptedMsg);

            // 5. 显示解密后的消息
            lblMessageDecrypted.Text = "✅ 解密成功！\n\n原始消息是：\n" + decryptedMessage;
            lblMessageDecrypted.ForeColor = System.Drawing.Color.Green;

            // 6. （可选）验证解密结果是否与原始消息一致
            string originalMsg = Session["originalMsg"] as string;
            if (!string.IsNullOrEmpty(originalMsg))
            {
                if (decryptedMessage == originalMsg)
                {
                    lblMessageDecrypted.Text += "\n\n✓ 解密结果与原始消息完全一致！";
                }
                else
                {
                    lblMessageDecrypted.Text += "\n\n⚠ 警告：解密结果与原始消息不一致！";
                }
            }

            // 7. （可选）显示加密时间
            if (Session["encryptTime"] != null)
            {
                DateTime encryptTime = (DateTime)Session["encryptTime"];
                TimeSpan elapsed = DateTime.Now - encryptTime;
                lblMessageDecrypted.Text += $"\n\n⏱ 从加密到解密耗时：{elapsed.TotalSeconds:F2} 秒";
            }

            // 8. 在服务器端输出日志
            System.Diagnostics.Debug.WriteLine($"[{DateTime.Now}] 消息已解密: {encryptedMsg} -> {decryptedMessage}");
        }
        catch (Exception ex)
        {
            // 错误处理
            lblMessageDecrypted.Text = "❌ 解密失败: " + ex.Message;
            lblMessageDecrypted.ForeColor = System.Drawing.Color.Red;

            // 记录错误日志
            System.Diagnostics.Debug.WriteLine($"[ERROR] 解密失败: {ex.Message}\n{ex.StackTrace}");
        }
    }

    /// <summary>
    /// "返回发送端" 按钮点击事件
    /// 跳转回Sender.aspx页面
    /// </summary>
    /// <param name="sender">事件发送者</param>
    /// <param name="e">事件参数</param>
    protected void btnBack_Click(object sender, EventArgs e)
    {
        // 跳转回Sender页面
        Response.Redirect("Sender.aspx");
    }

    /// <summary>
    /// 显示Session相关信息（用于教学演示）
    /// </summary>
    private void DisplaySessionInfo()
    {
        try
        {
            // 显示Session信息面板
            pnlSessionInfo.Visible = true;

            string info = "";

            // Session ID
            info += $"Session ID: {Session.SessionID}<br/>";

            // Session中的项数量
            info += $"Session项数量: {Session.Count}<br/>";

            // Session超时时间
            info += $"Session超时: {Session.Timeout} 分钟<br/>";

            // 列出Session中的所有键
            info += "Session中的键: ";
            foreach (string key in Session.Keys)
            {
                info += $"{key}, ";
            }
            info = info.TrimEnd(',', ' ');

            lblSessionInfo.Text = info;
        }
        catch (Exception ex)
        {
            lblSessionInfo.Text = "无法获取Session信息: " + ex.Message;
        }
    }
}
