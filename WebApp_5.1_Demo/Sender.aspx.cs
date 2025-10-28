using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

/*
 * ===========================================
 * 5.1.2 服务控件示例 - Sender 后台代码
 * ===========================================
 * 这个页面演示了：
 * 1. 如何使用Web控件（TextBox, Button, Label）
 * 2. 如何处理控件事件（OnClick）
 * 3. 如何使用Session在页面之间传递数据
 * 4. 如何调用业务逻辑类（EncryptorService）
 */

/// <summary>
/// Sender页面后台代码类
/// 继承自System.Web.UI.Page
/// </summary>
public partial class Sender : System.Web.UI.Page
{
    /// <summary>
    /// 页面加载事件
    /// 在页面每次加载时都会执行
    /// </summary>
    protected void Page_Load(object sender, EventArgs e)
    {
        // IsPostBack 用于判断是否是第一次加载页面
        // false：第一次访问页面
        // true：按钮点击后回发（PostBack）
        if (!IsPostBack)
        {
            // 第一次加载时的初始化操作
            lblEncryptedMessage.Text = "加密结果将显示在这里...";
        }
    }

    /// <summary>
    /// "Encrypt Now" 按钮点击事件
    /// 将用户输入的文本进行加密，并存储到Session中
    /// </summary>
    /// <param name="sender">事件发送者（按钮本身）</param>
    /// <param name="e">事件参数</param>
    protected void btnEncrypt_Click(object sender, EventArgs e)
    {
        try
        {
            // 1. 获取用户在文本框中输入的内容
            string inputMessage = txtInput.Text;

            // 2. 验证输入
            if (string.IsNullOrWhiteSpace(inputMessage))
            {
                lblEncryptedMessage.Text = "❌ 错误：请输入要加密的消息！";
                lblEncryptedMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            // 3. 创建加密服务对象
            // 注意：Encryptor.Service 类在 App_Code/EncryptorService.cs 中定义
            Encryptor.Service encryptService = new Encryptor.Service();

            // 4. 调用加密方法
            string encryptedMessage = encryptService.Encrypt(inputMessage);

            // 5. 将加密后的消息显示在Label控件上
            lblEncryptedMessage.Text = encryptedMessage;
            lblEncryptedMessage.ForeColor = System.Drawing.Color.Green;

            // 6. 将加密后的消息存储到Session中
            // Session 是用于在不同页面之间传递数据的机制
            // 键名："msgEncoded"，值：加密后的字符串
            Session["msgEncoded"] = encryptedMessage;

            // 也可以存储原始消息，供调试使用
            Session["originalMsg"] = inputMessage;

            // 记录加密时间
            Session["encryptTime"] = DateTime.Now;

            // 7. （可选）在服务器端输出日志
            // 实际项目中可以使用log4net等日志框架
            System.Diagnostics.Debug.WriteLine($"[{DateTime.Now}] 消息已加密: {inputMessage} -> {encryptedMessage}");
        }
        catch (Exception ex)
        {
            // 错误处理
            lblEncryptedMessage.Text = "❌ 加密失败: " + ex.Message;
            lblEncryptedMessage.ForeColor = System.Drawing.Color.Red;

            // 在实际项目中，应该记录详细的错误日志
            System.Diagnostics.Debug.WriteLine($"[ERROR] 加密失败: {ex.Message}\n{ex.StackTrace}");
        }
    }

    /// <summary>
    /// "Send to Receiver" 按钮点击事件
    /// 跳转到接收端页面（Receiver.aspx）
    /// </summary>
    /// <param name="sender">事件发送者（按钮本身）</param>
    /// <param name="e">事件参数</param>
    protected void btnSend_Click(object sender, EventArgs e)
    {
        try
        {
            // 检查Session中是否有加密的消息
            if (Session["msgEncoded"] == null)
            {
                lblEncryptedMessage.Text = "❌ 错误：请先加密消息再发送！";
                lblEncryptedMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            // 使用 Response.Redirect 方法跳转到另一个页面
            // 参数：目标页面的路径
            Response.Redirect("Receiver.aspx");

            // 注意：Redirect 后面的代码不会执行
        }
        catch (Exception ex)
        {
            lblEncryptedMessage.Text = "❌ 跳转失败: " + ex.Message;
            lblEncryptedMessage.ForeColor = System.Drawing.Color.Red;
        }
    }
}
