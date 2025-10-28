<%@ Application Language="C#" %>

<script runat="server">
    /*
     * ===========================================
     * 5.1.1 Web应用的构件 - Global.asax示例
     * ===========================================
     * 这个文件用于处理应用程序级别的事件：
     * - Application_Start：应用启动时
     * - Session_Start：用户会话开始时
     * - Application_Error：发生错误时
     * - Session_End：会话结束时
     * - Application_End：应用结束时
     */

    void Application_Start(object sender, EventArgs e)
    {
        // 应用程序启动时执行的代码
        // 例如：初始化全局变量、加载缓存等
        Application["StartTime"] = DateTime.Now;
        Application["VisitorCount"] = 0;
    }

    void Session_Start(object sender, EventArgs e)
    {
        // 新会话启动时执行的代码
        // 记录访问次数
        int count = (int)Application["VisitorCount"];
        Application.Lock();
        Application["VisitorCount"] = count + 1;
        Application.UnLock();

        // 可以设置会话超时时间（分钟）
        Session.Timeout = 20;
    }

    void Application_BeginRequest(object sender, EventArgs e)
    {
        // 每个请求开始时执行的代码
    }

    void Application_Error(object sender, EventArgs e)
    {
        // 发生未处理的错误时执行的代码
        Exception ex = Server.GetLastError();

        // 可以在这里记录错误日志
        // 例如：写入文件或数据库
        string errorLog = string.Format(
            "[{0}] Error: {1}\nStack: {2}\n",
            DateTime.Now,
            ex.Message,
            ex.StackTrace
        );

        // 这里可以写入日志文件
        // System.IO.File.AppendAllText(Server.MapPath("~/App_Data/error.log"), errorLog);

        // 清除错误，避免显示黄页
        Server.ClearError();

        // 可以重定向到错误页面
        // Response.Redirect("~/Error.aspx");
    }

    void Session_End(object sender, EventArgs e)
    {
        // 会话结束时执行的代码
        // 注意：只有在Web.config中将sessionstate mode设置为InProc时才会引发Session_End事件
    }

    void Application_End(object sender, EventArgs e)
    {
        // 应用程序关闭时执行的代码
    }
</script>
