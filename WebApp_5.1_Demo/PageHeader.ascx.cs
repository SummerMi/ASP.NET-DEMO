using System;
using System.Web.UI;

/// <summary>
/// PageHeader 用户控件
///
/// 知识点：5.1.2 服务控件 - 用户控件（User Control）
///
/// 用户控件的特点：
/// 1. 文件扩展名是 .ascx（不是 .aspx）
/// 2. 不能直接访问，只能被其他页面引用
/// 3. 可以在多个页面重复使用
/// 4. 有自己的属性和方法
/// 5. 可以包含HTML、Web控件和代码逻辑
/// </summary>
public partial class PageHeader : System.Web.UI.UserControl
{
    // ==================== 公共属性 ====================

    /// <summary>
    /// 页面标题属性
    /// 允许引用此控件的页面自定义标题文本
    /// </summary>
    public string PageTitle
    {
        get { return lblPageTitle.Text; }
        set { lblPageTitle.Text = value; }
    }

    /// <summary>
    /// 是否显示返回首页按钮
    /// </summary>
    public bool ShowHomeLink
    {
        get { return lnkHome.Visible; }
        set { lnkHome.Visible = value; }
    }


    // ==================== 事件处理 ====================

    /// <summary>
    /// 页面加载事件
    /// 每次用户控件被加载时执行
    /// </summary>
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // 显示当前时间
            lblCurrentTime.Text = DateTime.Now.ToString("yyyy年MM月dd日 HH:mm:ss");

            // 如果没有设置标题，使用默认值
            if (string.IsNullOrEmpty(lblPageTitle.Text) || lblPageTitle.Text == "页面标题")
            {
                lblPageTitle.Text = "ASP.NET Web应用示例";
            }
        }
    }
}
