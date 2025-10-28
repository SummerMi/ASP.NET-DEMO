using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

/// <summary>
/// Default首页后台代码
/// 展示应用程序统计信息和Session信息
/// </summary>
public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // 显示访问统计
            DisplayStatistics();

            // 显示Session信息
            DisplaySessionInfo();

            // 显示服务器时间
            lblServerTime.Text = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");
        }
    }

    /// <summary>
    /// 显示应用程序统计信息
    /// </summary>
    private void DisplayStatistics()
    {
        try
        {
            // 从Application中获取访问次数
            if (Application["VisitorCount"] != null)
            {
                lblVisitorCount.Text = Application["VisitorCount"].ToString();
            }
            else
            {
                lblVisitorCount.Text = "0";
            }

            // 计算应用程序运行时间
            if (Application["StartTime"] != null)
            {
                DateTime startTime = (DateTime)Application["StartTime"];
                TimeSpan uptime = DateTime.Now - startTime;
                lblUptime.Text = uptime.Days.ToString();
            }
            else
            {
                lblUptime.Text = "0";
            }

            // 显示Session超时时间
            lblSessionTime.Text = Session.Timeout.ToString();
        }
        catch (Exception ex)
        {
            // 错误处理
            System.Diagnostics.Debug.WriteLine($"显示统计信息出错: {ex.Message}");
        }
    }

    /// <summary>
    /// 显示Session信息
    /// </summary>
    private void DisplaySessionInfo()
    {
        try
        {
            // 显示Session ID
            lblSessionID.Text = Session.SessionID;
        }
        catch (Exception ex)
        {
            lblSessionID.Text = "无法获取";
            System.Diagnostics.Debug.WriteLine($"显示Session信息出错: {ex.Message}");
        }
    }
}
