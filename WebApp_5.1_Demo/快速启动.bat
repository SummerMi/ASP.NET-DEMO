@echo off
chcp 65001 >nul
cls
echo.
echo ╔═══════════════════════════════════════════════════════════╗
echo ║          📚 5.1.1 ^& 5.1.2 示例项目 - 快速启动           ║
echo ╚═══════════════════════════════════════════════════════════╝
echo.
echo 正在检查运行环境...
echo.

REM 检查是否安装了IIS Express
set IIS_EXPRESS_PATH_x86="C:\Program Files (x86)\IIS Express\iisexpress.exe"
set IIS_EXPRESS_PATH_x64="C:\Program Files\IIS Express\iisexpress.exe"

if exist %IIS_EXPRESS_PATH_x64% (
    echo ✓ 找到 IIS Express (64位)
    set IIS_EXPRESS=%IIS_EXPRESS_PATH_x64%
    goto :START_SERVER
)

if exist %IIS_EXPRESS_PATH_x86% (
    echo ✓ 找到 IIS Express (32位)
    set IIS_EXPRESS=%IIS_EXPRESS_PATH_x86%
    goto :START_SERVER
)

echo.
echo ❌ 未找到 IIS Express！
echo.
echo 请使用以下方法之一运行项目：
echo.
echo 方法1（推荐）：
echo   1. 打开 Visual Studio
echo   2. 文件 → 打开 → 网站
echo   3. 选择当前文件夹
echo   4. 按 F5 运行
echo.
echo 方法2：安装 IIS Express
echo   下载地址：https://www.microsoft.com/web/downloads/platform.aspx
echo.
pause
exit /b

:START_SERVER
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo  🚀 正在启动 IIS Express...
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo 项目路径: %cd%
echo 访问地址: http://localhost:8080/Default.aspx
echo.
echo ⚠️  请不要关闭此窗口！关闭窗口将停止服务器。
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.

REM 启动IIS Express
%IIS_EXPRESS% /path:"%cd%" /port:8080

REM 如果启动失败
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo  ❌ 服务器已停止
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo 可能的原因：
echo   - 端口 8080 已被占用（请关闭其他占用8080端口的程序）
echo   - 权限不足（尝试以管理员身份运行）
echo.
pause
